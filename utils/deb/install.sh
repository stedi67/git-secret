sudo mkdir -p /etc/apt/keyrings
wget -qO - 'https://gitsecret.jfrog.io/artifactory/api/gpg/key/public' | sudo gpg --dearmor -o /etc/apt/keyrings/git-secrets.gpg
sudo sh -c "echo 'deb [arch=amd64 signed-by=/etc/apt/keyrings/git-secrets.gpg] https://gitsecret.jfrog.io/artifactory/git-secret-deb git-secret main' >> /etc/apt/sources.list"
sudo apt-get update && sudo apt-get install -y git-secret

# Testing, that it worked:
git secret --version

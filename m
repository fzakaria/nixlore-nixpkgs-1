From: "ylbeethoven" <ylbeethoven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AWS SSM agent can not get instance credentials when any docker container is running
Date: Sun, 28 Jul 2024 11:25:58 +0000
Message-ID: <330622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330622
X-GitHub-Login: ylbeethoven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am testing NixOS to be used in production and notice ssm failed to work when any docker container is running.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create EC2 with nixos 24.05 image. 
```hcl
data "aws_ami" "nixos_x86_64" {
  most_recent = true
  owners      = ["427812963091"]
  filter {
    name   = "name"
    values = ["nixos/24.05*"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "x86" {
  count         = 1
  ami           = data.aws_ami.nixos_x86_64.id
  instance_type = "t3.medium"
  key_name      = aws_key_pair.ssh_key.id
  vpc_security_group_ids = [
    aws_security_group.ssh.id,
    aws_security_group.http.id,
    aws_security_group.https.id,
    aws_security_group.all_outbound_traffic.id
  ]
  subnet_id            = aws_subnet.public_subnet[0].id
  iam_instance_profile = aws_iam_instance_profile.ssm_instance_profile.name

  root_block_device {
    volume_size = 20
  }

  tags = {
    Name = "${local.name}-public-x86-ec2"
  }
}
```
2. run `aws --profile xx ssm start-session --target i-xxx` and make sure I can log in as `ssm-user`.
3. Enable docker with below config
```nix
  virtualisation.docker.enable = true;
  virtualisation.oci-containers.backend = "docker";
```
4. ssh to ec2, switch to root user and run a docker container as below
```bash
docker run --detach --name echo -p 8080:8080 mendhak/http-https-echo
```
5. try `aws --profile xxx ssm start-session --target i-xxx` again and this time I am getting below error
```bash
SessionId: xxx-c2zdcg4sawbrtpi6al6fitqbfq : document process failed unexpectedly: document worker timed out , check [ssm-document-worker]/[ssm-session-worker] log for crash reason
```
6. check `/var/log/amazon/ssm/amazon-ssm-agent.log` and I see below error
```bash
2024-07-28 21:20:25 INFO Checking if agent identity type OnPrem can be assumed
2024-07-28 21:20:25 INFO Checking if agent identity type EC2 can be assumed
2024-07-28 21:20:28 ERROR [EC2Identity] Failed to get instance info from IMDS. Err: failed to get identity instance id. Error: EC2MetadataError: failed to get IMDSv2 token and fallback to IMDSv1 is disabled
caused by: :
	status code: 0, request id:
caused by: RequestError: send request failed
caused by: Put "http://169.254.169.254/latest/api/token": dial tcp 169.254.169.254:80: connect: no route to host
2024-07-28 21:20:28 INFO Checking if agent identity type CustomIdentity can be assumed
2024-07-28 21:20:28 ERROR Agent failed to assume any identity
2024-07-28 21:20:28 ERROR failed to find identity, retrying: failed to find agent identity
```
7. SSH using ssh key, stop the container and I can ssh via ssm again.

### Expected behavior

Log in via SSM should always work when the agent is running.

### Additional context

Tested on both x86 and arm64 instance (nixos image), same behaviour.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@ip-xxx:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330622

From: "rv32ima" <rv32ima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Permissions for instance-specific folders on AWS EC2 AMIs are incorrect
Date: Mon, 14 Oct 2024 16:20:42 +0000
Message-ID: <348565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348565
X-GitHub-Login: rv32ima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm running a plain, relatively vanilla version of NixOS, using the AMI specified [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-ec2-amis.nix). I went to add my SSH key in, only to find out that I wasn't being let into my system for an unknown reason. After doing some further digging, I found that sshd was complaining due to bad permissions:
![CleanShot 2024-10-14 at 12 15 39@2x](https://github.com/user-attachments/assets/26d6c94f-2683-4063-b02f-f24758f011f0)

This seemed strange to me, as I had not run any commands inside of the system to change the permissions. Upon further investigation, I found that /etc/sshd was owned by '755:root':
![image](https://github.com/user-attachments/assets/ad653e0c-fcb4-434b-aaea-3d69a9a2551f)
As well, /etc/ec2-metadata is also owned by '755:root':
![image](https://github.com/user-attachments/assets/45ac0d58-e9c9-4547-9e7b-c1a7c9597d6c)
  
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch a new EC2 instance with one of the NixOS AMIs
2. Add a new user, and set the openssh.authorizedKeys.keys attr to a key that you control
3. Attempt to SSH into the instance
4. ...
5. Bang your head against the wall

### Expected behavior
/etc/ssh and /etc/ec2-metadata should be owned by `root:root`

### Notify maintainers
@arianvp 

### Metadata

```console
[root@ip-172-31-33-110:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.11 (Vicuna), 24.11.20241010.b69de56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348565

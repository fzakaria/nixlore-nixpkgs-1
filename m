From: "basbebe" <basbebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ec2-data: /etc/ssh owned by "755"
Date: Thu, 10 Oct 2024 05:48:56 +0000
Message-ID: <347672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347672
X-GitHub-Login: basbebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#340489 seems to have introduced two lines that apply a `chown` where a `chmod` seems to have been intended.

This makes VMs using that module unavailable via SSH since permissions are incorrect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build NixOS config using unstable branch and ec2-data (e.g. openstack-config)
2. Switch
3. check permissions of `/etc/ssh`

### Expected behavior
`/etc/ssh` and `root/.ssh` should be owned by root and have permissions of 0755 / 0700

### Notify maintainers

@r-vdp 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347672

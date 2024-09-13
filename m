From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Documentation:_podman_=E5=AE=B9=E5=99=A8=E5=BC=80=E6=9C=BA?= =?utf-8?q?=E8=87=AA=E5=90=AF=E5=8A=A8_Podman_container_booting_and_self-b?= =?utf-8?q?ooting?=
Date: Fri, 13 Sep 2024 14:09:40 +0000
Message-ID: <341589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341589
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

重启后容器需要手动切换到root启动
Containers need to be manually switched to root boot after reboot
```
podman-compose up -d
```
通过systemd自启Self-boot via systemd
```
podman generate systemd --name your-container-name --files --new

sudo mv container-your-container-name.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable container-your-container-name.service
sudo systemctl start container-your-container-name.service
```
但我想手动修改系统相关会被rebuild覆盖  怎么用nix flake配置呢
But I want to manually change the system-related changes that will be overwritten by rebuild How do I configure it with nix flake?
## Proposal

## Checklist

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341589

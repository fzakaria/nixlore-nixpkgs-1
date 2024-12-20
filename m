From: "Joseph-DiGiovanni" <Joseph-DiGiovanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spacenavd service not enabled despite being enabled in config
Date: Fri, 20 Dec 2024 01:03:41 +0000
Message-ID: <366684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366684
X-GitHub-Login: Joseph-DiGiovanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spacenavd service does not start automatically as expected. It works fine once started with `systemctl start spacenavd.service`.

Steps to reproduce the behavior:

1. Add `hardware.spacenavd.enable = true;` to config
2. Rebuild
3. Reboot
4. Spacenavd.service is inactive, `systemctl is-enabled spacenavd.service` returns `linked` rather than `enabled`

My full config is available [here](https://github.com/Joseph-DiGiovanni/Nix) with the [relevant changes](https://github.com/Joseph-DiGiovanni/Nix/commit/ae56fb415d5f76d526f4989ee9930b5d1e58f796)

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`
```

## Notify maintainers

@Sohalt 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366684

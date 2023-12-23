From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hibernation not being automatic using a swap file
Date: Sat, 23 Dec 2023 20:58:32 +0000
Message-ID: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Describe the bug**
systemctl can't find the file to hibernate to
so yeah no hibernation

**Expected behavior**

hibernation working

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


**Additional context**
https://discourse.nixos.org/t/btrfs-swap-not-enough-swap-space-for-hibernation/36805
my whole filesystem is encrypted excluding the boot partition

![image](https://github.com/NixOS/nix/assets/77834479/f2806506-eb80-41d4-b833-5323dc98c2b7)
this shows that the swap actually works
![image](https://github.com/NixOS/nix/assets/77834479/65ea4dc1-59a3-490d-bce1-a06a1213d506)
this shows specifically the errors

[my journalctl -b 0 --system](https://github.com/NixOS/nix/files/13759989/broken_hibernation.log)

basically copied from https://github.com/NixOS/nix/issues/9660
also I don't really know if this is a btrfs or a kernel or systemd issue so not mentioning anyone

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276374

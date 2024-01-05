From: "marvix97" <marvix97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plymouth makes system unable to boot after garbage collection
Date: Fri, 05 Jan 2024 23:32:24 +0000
Message-ID: <280505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280505
X-GitHub-Login: marvix97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When plymouth is enabled, running `nix store gc --debug` or  `nix-garbage-collection`

makes every generation with it enabled unable to boot, with a black screen after Stage 1. 


Booting a generation without it, or disabling it by removing "splash" from cmdline, works and makes the system boot. 

Also, reinstalling the system makes plymouth work again, until the next garbage collection.

Unfortunately, I have no logs to provide, since I can't see them, if any.

**Steps To Reproduce**

1. NixOS installed with **`boot.plymouth.enable = true`**

2. Run `nix store gc --debug`
3. Reboot
4. Black screen after stage 1


**Expected behavior**

The system boots with the splash screen

**`nix-env --version` output**
nix-env (Nix) 2.18.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280505

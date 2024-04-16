From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kvmfr
Date: Tue, 16 Apr 2024 14:07:57 +0000
Message-ID: <304559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304559
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *kvmfr*

### Build log
```console
[user@system:~]$ nixos-rebuild boot
building the system configuration...                                                                                                                                   
error: builder for '/nix/store/yf0bzpdyzg0rrgf3mls6wnsly5k2b84c-kvmfr-B7-rc1.drv' failed with exit code 1;                                                             
       last 8 log lines:                                                                                                                                               
       > Running phase: unpackPhase                                                                                                                                    
       > unpacking source archive /nix/store/gxa54xkyx9482zac5q1nkjwgbjph1cq9-source                                                                                   
       > source root is source/module                                                                                                                                  
       > Running phase: patchPhase                                                                                                                                     
       > applying patch /nix/store/p1zcdm98cswfmbyi8pvf1d0m3vv8iii2-linux-6-4-compat.patch                                                                             
       > patching file kvmfr.c                                                                                                                                         
       > Hunk #1 FAILED at 539.                                                                                                                                        
       > 1 out of 1 hunk FAILED -- saving rejects to file kvmfr.c.rej                                                                                                  
       For full logs, run 'nix log /nix/store/yf0bzpdyzg0rrgf3mls6wnsly5k2b84c-kvmfr-B7-rc1.drv'.                                                                      
error: 1 dependencies of derivation '/nix/store/llvs7yphmcg793qm5rwv8bj6xq1vqcyr-linux-6.8.5-modules.drv' failed to build                                              
error: 1 dependencies of derivation '/nix/store/gzxxihkwmavmhxrv8shznnpxh48klv0r-nixos-system-Yon-24.05.20240412.cfd6b5f.drv' failed to build

[user@system:~]$ nix log /nix/store/yf0bzpdyzg0rrgf3mls6wnsly5k2b84c-kvmfr-B7-rc1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/gxa54xkyx9482zac5q1nkjwgbjph1cq9-source
source root is source/module
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/p1zcdm98cswfmbyi8pvf1d0m3vv8iii2-linux-6-4-compat.patch
patching file kvmfr.c
Hunk #1 FAILED at 539.
1 out of 1 hunk FAILED -- saving rejects to file kvmfr.c.rej
```
### Notify maintainers
@j-brn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304559

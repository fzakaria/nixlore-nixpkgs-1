From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Date: Sun, 14 Apr 2024 18:33:24 +0000
Message-ID: <304090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304090
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error screen after suspend
```console
Apr 14 16:44:01 nixos kernel: ==================================================================
Apr 14 16:44:01 nixos kernel: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Apr 14 16:44:01 nixos kernel: Use-after-free read at 0x0000000040d712ce (in kfence-#252):
Apr 14 16:44:01 nixos kernel: 
Apr 14 16:44:01 nixos kernel: 
Apr 14 16:44:01 nixos kernel: CPU: 10 PID: 1633 Comm: kwin_wayla:cs0 Tainted: P    B      O       6.6.26 #1-NixOS
Apr 14 16:44:01 nixos kernel: Hardware name: LENOVO 82JU/LNVNB161216, BIOS GKCN60WW 03/07/2023
Apr 14 16:44:01 nixos kernel: ==================================================================
Apr 14 20:18:24 nixos kernel: ==================================================================
Apr 14 20:18:24 nixos kernel: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Apr 14 20:18:24 nixos kernel: Use-after-free read at 0x00000000362c5f46 (in kfence-#56):
Apr 14 20:18:24 nixos kernel: 
Apr 14 20:18:24 nixos kernel: 
Apr 14 20:18:24 nixos kernel: CPU: 3 PID: 186975 Comm: systemd-sleep Tainted: P    B      O       6.6.26 #1-NixOS
Apr 14 20:18:24 nixos kernel: Hardware name: LENOVO 82JU/LNVNB161216, BIOS GKCN60WW 03/07/2023
Apr 14 20:18:24 nixos kernel: ==================================================================
Apr 14 20:18:37 nixos kernel: ==================================================================
Apr 14 20:18:37 nixos kernel: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Apr 14 20:18:37 nixos kernel: Use-after-free read at 0x0000000034ce0747 (in kfence-#163):
Apr 14 20:18:37 nixos kernel: 
Apr 14 20:18:37 nixos kernel: 
Apr 14 20:18:37 nixos kernel: CPU: 10 PID: 1633 Comm: kwin_wayla:cs0 Tainted: P    B      O       6.6.26 #1-NixOS
Apr 14 20:18:37 nixos kernel: Hardware name: LENOVO 82JU/LNVNB161216, BIOS GKCN60WW 03/07/2023
Apr 14 20:18:37 nixos kernel: ==================================================================

```


### Steps To Reproduce
This happened to me the 2 times my laptop was on suspend 
Steps to reproduce the behavior:
1. open firefox
2. suspend 
3. reopen laptop

### Screenshots

![Screenshot_20240414_202638](https://github.com/NixOS/nixpkgs/assets/88722623/40be3a64-b03e-4603-b695-b6a3b4a229ce)


### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`


```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304090

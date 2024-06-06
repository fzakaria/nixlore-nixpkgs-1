From: "lateef-k" <lateef-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode on aarch64
Date: Thu, 06 Jun 2024 10:13:27 +0000
Message-ID: <317704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317704
X-GitHub-Login: lateef-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure when building VScode on Aarch64

### Build log
```
warning: Git tree '/home/ludvi/dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/ludvi/dotfiles' is dirty
error: builder for '/nix/store/ii4127my526880by31r4d9mwcj9xfi5r-vscode-1.89.1.drv' failed with exit code 1;
       last 10 log lines:
       >     from ..dwarf.dwarfinfo import DWARFInfo, DebugSectionDescriptor, DwarfConfig
       >   File "/nix/store/g5lviyl88cxqd5s42g2yk7mzr1s1jgyd-python3-3.11.9-env/lib/python3.11/site-packages/elftools/dwarf/dwarfinfo.py", line 17, in <module>
       >     from .structs import DWARFStructs
       >   File "/nix/store/g5lviyl88cxqd5s42g2yk7mzr1s1jgyd-python3-3.11.9-env/lib/python3.11/site-packages/elftools/dwarf/structs.py", line 10, in <module>
       >     from logging.config import valid_ident
       >   File "/nix/store/czlizmr5dmpxi7ysqknxys82776hldgk-python3-3.11.9/lib/python3.11/logging/config.py", line 30, in <module>
       >     import logging.handlers
       >   File "/nix/store/czlizmr5dmpxi7ysqknxys82776hldgk-python3-3.11.9/lib/python3.11/logging/handlers.py", line 28, in <module>
       >     import queue
       > ModuleNotFoundError: No module named 'queue'
       For full logs, run 'nix log /nix/store/ii4127my526880by31r4d9mwcj9xfi5r-vscode-1.89.1.drv'.
error: 1 dependencies of derivation '/nix/store/f28h458zx5qj5hj1msxa4vdvvymrvik2-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/drxlsbvv3hd3w0lzw6w9qgqmgmzc9igx-nixos-system-ludnix-24.11.20240527.9ca3f64.drv' failed to build
```
### Additional Context

Here is my system `flake.nix` inputs in case you need it:
```nix
inputs = {
  # Nixpkgs
  nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  # Home manager
  home-manager.url = "github:nix-community/home-manager";
  home-manager.inputs.nixpkgs.follows = "nixpkgs";
  neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
  nixvim = {
    url = "github:nix-community/nixvim";
    inputs.nixpkgs.follows = "nixpkgs";
  };
};
```
### Notify maintainers

@eadwu
@Synthetica9
@bobby285271
@Enzime

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240424.dd37924`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/22chir190mpfvp59lgh39q7fp7w77br9-source`
```
---

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add vscode to your config:
```nix
environment.systemPackages = with pkgs;
[
    vscode
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317704

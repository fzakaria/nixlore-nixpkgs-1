From: "mcrocker" <mcrocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mkdocs-awesome-pages-plugin
Date: Mon, 22 Jul 2024 15:59:40 +0000
Message-ID: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191
X-GitHub-Login: mcrocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Create shell.nix:
   ```
   # shell.nix
   let
     pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/1d9c2c9b3e71b9ee663d11c5d298727dace8d374.tar.gz") {};  # unstable 2024-07-19T18:15:17-0500
     # pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/c19d62ad2265b16e2199c5feb4650fe459ca1c46.tar.gz") {}; # unstable 2024-07-21T14:07:44-0500 latest, but tagged with Build Problem, so used the previous one,
   in pkgs.mkShell {
     packages = [
       (pkgs.python3.withPackages (python-pkgs: [
         python-pkgs.mkdocs # Not needed for the failue, but seems logical to have it here,
         python-pkgs.mkdocs-awesome-pages-plugin
       ]))
     ];
   }
   ```
2. run `nix-shell` command,

### Build log

https://gist.github.com/mcrocker/74f7ce884d33011de17b6993c710a270

### Additional context

* mkdocs-awesome-pages-plugin is only available in unstable, so pinned to a recent build hash to ensure reproducibility, but fails with 
* fails the same way for python3, python311 and python312

### Notify maintainers

@phaer 

### Metadata

```console
user@developer ~/g/d-mkdocs (JiraID-bug-description)> nix-shell -p nix-info --run "nix-info -m"                     10:35:05
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.118.1.el7.x86_64, CentOS Linux, 7 (Core), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329191

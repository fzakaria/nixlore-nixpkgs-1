From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.aarch64-multiplatform.buildGoModule requires go to be built
Date: Wed, 01 Nov 2023 09:57:03 +0000
Message-ID: <264775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264775
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building any go package with `pkgsCross.aarch64-multiplatform.buildGoModule` requires golang to be built locally.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix build nixpkgs#pkgsCross.aarch64-multiplatform.syncthing
```
or some other packages. It will show building go toolchain 1, 2 and 3.

### Expected behavior
Go package to use should be in cache of course.

### Notify maintainers

@zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
=> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-zen1, NixOS, 23.11 (Tapir), 23.11.20231006.87828a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/g68f5abh3xhcz8xsdlfw7wkgkkcx3nwy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264775

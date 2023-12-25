From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: lib.meta.availableOn broken on unsupported platforms
Date: Mon, 25 Dec 2023 22:32:19 +0000
Message-ID: <276795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276795
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
```
❯ nix repl --show-trace
Welcome to Nix 2.19.2. Type :? for help.

nix-repl> :lf nixpkgs
Added 15 variables.

nix-repl> with legacyPackages.aarch64-darwin; lib.meta.availableOn "aarch64-darwin" cudaPackages.cuda_nvcc
...

         at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/development/cuda-modules/generic-builders/multiplex.nix:79:16:

           78|   # Get all of the packages for our given platform.
           79|   redistArch = flags.getRedistArch hostPlatform.system;
             |                ^
           80|

       … while calling 'getRedistArch'

         at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/development/cuda-modules/flags.nix:136:5:

          135|   getRedistArch =
          136|     nixSystem:
             |     ^
          137|     if nixSystem == "aarch64-linux" then

       error: Unsupported Nix system: aarch64-darwin
nix-repl> with legacyPackages.aarch64-darwin; lib.meta.availableOn "aarch64-darwin" mkl                   
false
```
### Expected behavior

Both return `false`

### Notify maintainers

@NixOS/cuda-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix flake metadata nixpkgs
Resolved URL:  path:/nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source?lastModified=1702830618&narHash=sha256-lvhwIvRwhOLgzbRuYkqHy4M5cQHYs4ktL6/hyuBS6II%3D&rev=91a00709aebb3602f172a0bf47ba1ef013e34835
Locked URL:    path:/nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source?lastModified=1702830618&narHash=sha256-lvhwIvRwhOLgzbRuYkqHy4M5cQHYs4ktL6/hyuBS6II%3D&rev=91a00709aebb3602f172a0bf47ba1ef013e34835
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source
Revision:      91a00709aebb3602f172a0bf47ba1ef013e34835
Last modified: 2023-12-17 16:30:18
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276795

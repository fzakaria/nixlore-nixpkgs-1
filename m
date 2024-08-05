From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `alire` tool fails to build on aarch64-darwin
Date: Mon, 05 Aug 2024 19:45:07 +0000
Message-ID: <332550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332550
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.alire`
2. fails

### Build log
```
installing 'alire-2.0.1'
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'alire-2.0.1'
         whose name attribute is located at /nix/store/m7kzsp0rp49fg9njfa4yx1q5xfg817mm-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'alire-2.0.1'
         at /nix/store/m7kzsp0rp49fg9njfa4yx1q5xfg817mm-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7:
          374|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          375|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          376|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Unsupported system: aarch64-darwin

```
### Additional context
search.nixos.org states that  the package is available for the `aarch64-darwin` platform yet the error upon deriving says the opposite.

Platforms
[aarch64-darwin](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.alire.aarch64-darwin)
[aarch64-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.alire.aarch64-linux)
[i686-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.alire.i686-linux)
[x86_64-darwin](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.alire.x86_64-darwin)
[x86_64-linux](https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.alire.x86_64-linux)

### Notify maintainers
@atalii

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs` here
```
---

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332550

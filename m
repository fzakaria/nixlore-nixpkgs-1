From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open nvidia configuration still asks for unfree packages
Date: Fri, 06 Dec 2024 17:17:49 +0000
Message-ID: <362500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362500
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I was following the advice from https://wiki.nixos.org/wiki/NVIDIA#Kernel_modules_from_NVIDIA and enabled `hardware.nvidia.open = true`.

Still, my system configuration was asking me to whitelist `nvidia-x11` package due to having an `unfreeRedistributable` license.

## Steps To Reproduce

Steps to reproduce the behavior:
```nix
nix-repl> nixosConfigurations.yajothink.config.hardware.nvidia.open            
true

nix-repl> nixosConfigurations.yajothink.config.hardware.nvidia.package.version
"560.35.03"

nix-repl> nixosConfigurations.yajothink.config.hardware.nvidia.package         
error:
       … in the condition of the assert statement
         at /nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source/lib/customisation.nix:365:17:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘nvidia-x11-560.35.03-6.11.5’ in /nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source/pkgs/os-specific/linux/nvidia-x11/generic.nix:278 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "nvidia-x11"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
## Expected behavior

Using open drivers, I shouldn't have the error.

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`

## Notify maintainers

@niskae @edwtjo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362500

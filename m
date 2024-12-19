From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: paperless-ngx on RISC-V (requires Java, but why?)
Date: Thu, 19 Dec 2024 13:29:45 +0000
Message-ID: <366533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366533
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

I added and enabled `paperless` to my `services` configuration.

## Build log

Build Log
```

       … while evaluating derivation 'paperless-ngx-2.13.5'
         whose name attribute is located at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'installPhase' of derivation 'paperless-ngx-2.13.5'
         at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/by-name/pa/paperless-ngx/package.nix:235:3:
          234|
          235|   installPhase =
             |   ^
          236|     let

       … from call site
         at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/by-name/pa/paperless-ngx/package.nix:237:20:
          236|     let
          237|       pythonPath = python.pkgs.makePythonPath dependencies;
             |                    ^
          238|     in

....

     … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.12-kombu-5.4.2'
         whose name attribute is located at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-kombu-5.4.2'
         at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/stdenv/generic/make-derivation.nix:380:7:
          379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/lib/customisation.nix:352:13:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          353|           } //

...

   … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.12-kazoo-2.10.0'
         whose name attribute is located at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'python3.12-kazoo-2.10.0'
         at /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;


...

   error: Package ‘openjdk-headless-8u432-b06’ in /nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source/pkgs/development/compilers/openjdk/generic.nix:623 is not available on the requested hostPlatform:
         hostPlatform.config = "riscv64-unknown-linux-gnu"
         package.meta.platforms = [
           "i686-linux"
           "x86_64-linux"
           "aarch64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
## Additional context

If I understand the output correctly, `paperless-ngx` requires `celery`, which in turn requires `kombu` which pulls in `kazoo` (the client for Zookeeper), which should be optional.

Apache Zookeeper runs on Java, which is not available yet on RISC-V. That makes it impossible to run Paperless on RISC-V yet.

## Metadata

 - system: `"riscv64-linux"`
 - host os: `Linux 6.12.4, NixOS, 24.11 (Vicuna), 24.11.20241211.7db18b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11-small, nixos-hardware"`
 - nixpkgs: `/nix/store/v0ypnm4vjmsl3jzxg6diiiycxyrycwjp-source`

## Notify maintainers

  @leona
  @SuperSandro2000
  @erikarvstedt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366533

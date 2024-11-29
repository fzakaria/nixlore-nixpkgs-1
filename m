From: "BorgPrincess" <BorgPrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-functions-core-tools
Date: Fri, 29 Nov 2024 15:59:39 +0000
Message-ID: <360154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360154
X-GitHub-Login: BorgPrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. See under context

## Build log

Build Log
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'MitC'
         whose name attribute is located at /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'MitC'
         at /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:380:7:
          379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘dotnet-sdk-6.0.428’ in /nix/store/k5g5frkf231kzsrnc8szlg229ychpcqy-nixpkgs/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:212 is marked as insecure, refusing to evaluate.


       Known issues:
        - Dotnet SDK 6.0.428 is EOL, please use 8.0 (LTS) or 9.0 (Current)

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘dotnet-sdk-6.0.428’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "dotnet-sdk-6.0.428"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘dotnet-sdk-6.0.428’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "dotnet-sdk-6.0.428"
              ];
            }
```
## Additional context

I am running direnv with this shell.nix:
```
let
    pkgs = import <nixpkgs> {
        config = {
            allowUnfree = true;
            # azure-functions-core-tools currently relies on this
            permittedInsecurePackages = [
              "dotnet-sdk-wrapped-6.0.428"
            ];
        };
        overlays = [];
    };
in
with pkgs;
mkShellNoCC {
    name = "MitC";
    packages = [
        azure-cli
        # azure-functions-core-tools
        jq
        python312Full
        pipenv
        terraform
    ];
}
```
and the channels
```
nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable

```
Strangely, adding the `permittedInsecurePackages` to the `shell.nix` made no difference?

The issue started to occur on 2024-11-28. I presume that updating the dotnet version in the package source should do the trick.

Thank you very much for all your efforts maintaining this! 😃

## Metadata

 nix-shell -p nix-info --run "nix-info -m"
these 15 paths will be fetched (58.44 MiB download, 269.48 MiB unpacked):
  /nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1
  /nix/store/mkgxzw8bdg0974njrhq29kgwmgk35wid-binutils-2.43.1-lib
  /nix/store/9bacph866qhmr2zfib1h49jixq5hhd01-binutils-wrapper-2.43.1
  /nix/store/swvs52wx5a5j9mv91mingbak5pn4h1i0-expand-response-params
  /nix/store/xzfmarrq8x8s4ivpya24rrndqsq2ndiz-gcc-13.3.0
  /nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0
  /nix/store/26dy2y29fhissya64ygahwpidpvs3bm3-glibc-2.40-36-bin
  /nix/store/aax0hx68i2ikhpf27hdm6a2a209d4s6p-glibc-2.40-36-dev
  /nix/store/617chz8a4p5kz09ij8s9ns05iafzbpcc-gmp-6.3.0
  /nix/store/zj93rq650fz6v25qw39sm025ya4k8plp-isl-0.20
  /nix/store/h82a48wb6i6g42fbpxl7z7s40pw93g0n-libmpc-1.3.1
  /nix/store/dvsai0ym9czjl5mcsarcdwccb70615n4-linux-headers-6.10
  /nix/store/93ph6f74wihfir4vyz2sj88d2vn2vq7y-mpfr-4.2.1
  /nix/store/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8-nix-info
  /nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux
copying path '/nix/store/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/swvs52wx5a5j9mv91mingbak5pn4h1i0-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/dvsai0ym9czjl5mcsarcdwccb70615n4-linux-headers-6.10' from 'https://cache.nixos.org'...
copying path '/nix/store/26dy2y29fhissya64ygahwpidpvs3bm3-glibc-2.40-36-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/617chz8a4p5kz09ij8s9ns05iafzbpcc-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mkgxzw8bdg0974njrhq29kgwmgk35wid-binutils-2.43.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zj93rq650fz6v25qw39sm025ya4k8plp-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/93ph6f74wihfir4vyz2sj88d2vn2vq7y-mpfr-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h82a48wb6i6g42fbpxl7z7s40pw93g0n-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/aax0hx68i2ikhpf27hdm6a2a209d4s6p-glibc-2.40-36-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xzfmarrq8x8s4ivpya24rrndqsq2ndiz-gcc-13.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9bacph866qhmr2zfib1h49jixq5hhd01-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-49-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240627_b44909ac`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/michaela/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@mdarocha
@detegr
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360154

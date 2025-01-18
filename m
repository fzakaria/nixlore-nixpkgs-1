From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: fix cargoSetupHook for cross-compiling
Date: Sat, 18 Jan 2025 05:42:49 +0000
Message-ID: <374220.rc1920982967@nixpkgs.nixlore.dev>
In-Reply-To: <374220.rc1918047918@nixpkgs.nixlore.dev>
References: <374220@nixpkgs.nixlore.dev> <374220.rc1918047918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374220#discussion_r1920982967
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -67,11 +67,11 @@
>          cargoConfig = ''
>            [target."${stdenv.buildPlatform.rust.rustcTarget}"]
>            "linker" = "${rust.envVars.ccForBuild}"
> -          ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
> -            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
> -            "linker" = "${rust.envVars.ccForHost}"
> +          ${lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
> +          [target."${stdenv.targetPlatform.rust.rustcTarget}"]

NB: Neither of these builds will succeed due to #355788, but the comparison will still highlight the issue I'm trying to fix.
Command run within nixpkgs
`nix build .#pkgs.pkgsCross.aarch64-multiplatform-musl.uutils-coreutils --keep-failed`

1. HEAD commit as of PR submission.
```
nixpkgs  HEAD @ fa4acf2 ⩮ ❯ git rev-parse --verify HEAD
fa4acf2cd577405bbfee72aaff47b5d744120ded

/tmp/nix-build-uutils-coreutils-aarch64-unknown-linux-musl-0.0.28.drv-1/build🔒 ❯ cat .cargo/config.toml
[source."crates-io"]
"replace-with" = "vendored-sources"

[source."vendored-sources"]
"directory" = "/build/uutils-coreutils-0.0.28-vendor.tar.gz"


    [target."x86_64-unknown-linux-gnu"]
"linker" = "/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/cc"

"rustflags" = [ "-C", "target-feature=-crt-static" ]
```
Note: missing the target arch; since [optionalString](https://github.com/NixOS/nixpkgs/blob/6e0876c53ae460ac162a8931a537f951cbc0a0d5/pkgs/build-support/rust/hooks/default.nix#L70) is comparing cargoSetupHook's stdenv.buildPlatform.config & stdenv.hostPlatform.config, it doesn't think cross compiling is happening.

2. This PR
```
nixpkgs  cargoSetupHook-CC-Fix @ f4d4585 ⩮ ❯ git rev-parse --verify HEAD
f4d45857c57a2666607aaee31ca3435f3e795206

nix build .#pkgs.pkgsCross.aarch64-multiplatform-musl.uutils-coreutils --keep-failed

/tmp/nix-build-uutils-coreutils-aarch64-unknown-linux-musl-0.0.28.drv-0/build🔒 ❯ cat .cargo/config.toml
[source."crates-io"]
"replace-with" = "vendored-sources"

[source."vendored-sources"]
"directory" = "/build/uutils-coreutils-0.0.28-vendor.tar.gz"


    [target."x86_64-unknown-linux-gnu"]
"linker" = "/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/cc"
[target."aarch64-unknown-linux-musl"]
"linker" = "/nix/store/8wpgjac2kf0rc1jkgj4h7vfgaszs9fbh-aarch64-unknown-linux-musl-gcc-wrapper-14-20241116/bin/aarch64-unknown-linux-musl-cc"

"rustflags" = [ "-C", "target-feature=-crt-static" ]

```

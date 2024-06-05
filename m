From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Wed, 05 Jun 2024 16:01:50 +0000
Message-ID: <317477.rc1628047369@nixpkgs.nixlore.dev>
In-Reply-To: <317477.patch.0af27a5615ae@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev> <317477.patch.0af27a5615ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628047369
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvpx/default.nix b/pkgs/development/libraries/libvpx/default.nix
> @@ -164,7 +168,7 @@ stdenv.mkDerivation rec {
>                      experimentalFpMbStatsSupport ||
>                      experimentalEmulateHardwareSupport) "experimental")
>    ] ++ optionals (stdenv.isBSD || stdenv.hostPlatform != stdenv.buildPlatform) [
> -    "--force-target=${stdenv.hostPlatform.parsed.cpu.name}-${kernel}-gcc"
> +    "--target=${cpu}-${kernel}-gcc"

```suggestion
    "--force-target=${cpu}-${kernel}-gcc"
```

the change from `--force-target` to `--target` seems to break `nix-build -A pkgsCross.aarch64-multiplatform.libvpx` (from a x86_64-linux builder). if i use `--force-target` it builds for aarch64 and `pkgsCross.armv7l-hf-multiplatform.libvpx`. i haven't checked what the difference is, the error was during configure:
```
Unrecognized toolchain 'aarch64-linux-gcc'
```

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: fix cross compiling
Date: Wed, 05 Jun 2024 18:10:59 +0000
Message-ID: <317477.rc1628209876@nixpkgs.nixlore.dev>
In-Reply-To: <317477.rc1628047369@nixpkgs.nixlore.dev>
References: <317477@nixpkgs.nixlore.dev> <317477.rc1628047369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317477#discussion_r1628209876
X-GitHub-Login: RossComputerGuy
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

Interesting, looking at the supported systems according to the configure script. These are the only supported targets:
```
Supported targets:
    arm64-android-gcc        arm64-darwin-gcc         arm64-darwin20-gcc
    arm64-darwin21-gcc       arm64-darwin22-gcc       arm64-darwin23-gcc
    arm64-linux-gcc          arm64-win64-gcc          arm64-win64-vs15
    arm64-win64-vs16         arm64-win64-vs16-clangcl arm64-win64-vs17
    arm64-win64-vs17-clangcl
    armv7-android-gcc        armv7-darwin-gcc         armv7-linux-rvct
    armv7-linux-gcc          armv7-none-rvct          armv7-win32-gcc
    armv7-win32-vs14         armv7-win32-vs15         armv7-win32-vs16
    armv7-win32-vs17
    armv7s-darwin-gcc
    armv8-linux-gcc
    loongarch32-linux-gcc
    loongarch64-linux-gcc
    mips32-linux-gcc
    mips64-linux-gcc
    ppc64le-linux-gcc
    sparc-solaris-gcc
    x86-android-gcc          x86-darwin8-gcc          x86-darwin8-icc
    x86-darwin9-gcc          x86-darwin9-icc          x86-darwin10-gcc
    x86-darwin11-gcc         x86-darwin12-gcc         x86-darwin13-gcc
    x86-darwin14-gcc         x86-darwin15-gcc         x86-darwin16-gcc
    x86-darwin17-gcc         x86-iphonesimulator-gcc  x86-linux-gcc
    x86-linux-icc            x86-os2-gcc              x86-solaris-gcc
    x86-win32-gcc            x86-win32-vs14           x86-win32-vs15
    x86-win32-vs16           x86-win32-vs17
    x86_64-android-gcc       x86_64-darwin9-gcc       x86_64-darwin10-gcc
    x86_64-darwin11-gcc      x86_64-darwin12-gcc      x86_64-darwin13-gcc
    x86_64-darwin14-gcc      x86_64-darwin15-gcc      x86_64-darwin16-gcc
    x86_64-darwin17-gcc      x86_64-darwin18-gcc      x86_64-darwin19-gcc
    x86_64-darwin20-gcc      x86_64-darwin21-gcc      x86_64-darwin22-gcc
    x86_64-darwin23-gcc      x86_64-iphonesimulator-gcc x86_64-linux-gcc
    x86_64-linux-icc         x86_64-solaris-gcc       x86_64-win64-gcc
    x86_64-win64-vs14        x86_64-win64-vs15        x86_64-win64-vs16
    x86_64-win64-vs17
    generic-gnu
```

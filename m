From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Fri, 24 May 2024 19:59:58 +0000
Message-ID: <300386.rc1613964160@nixpkgs.nixlore.dev>
In-Reply-To: <300386.rc1607161655@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.rc1607161655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1613964160
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -6,6 +6,7 @@ let
>    runtime_paths = lib.makeBinPath (with pkgsHostHost; [
>      coreutils file findutils gawk gnugrep gnused jdk python3 which
>    ]) + ":${platform-tools}/platform-tools";
> +  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);

The issue with missing `libxml2.so.2` is easy to reproduce, try running `ld` from the NDK:
`$ANDROID_SDK_ROOT/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/bin/ld` where `ANDROID_SDK_ROOT` is `${androidSdk}/libexec/android-sdk`.

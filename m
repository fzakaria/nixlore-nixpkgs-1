From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Mon, 20 May 2024 21:43:05 +0000
Message-ID: <300386.rc1607319959@nixpkgs.nixlore.dev>
In-Reply-To: <300386.rc1607161655@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev> <300386.rc1607161655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#discussion_r1607319959
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -6,6 +6,7 @@ let
>    runtime_paths = lib.makeBinPath (with pkgsHostHost; [
>      coreutils file findutils gawk gnugrep gnused jdk python3 which
>    ]) + ":${platform-tools}/platform-tools";
> +  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);

The issue is the same as in #298285 just swapped `libc++.so.1` with `libxml2.so.2` (so I think one step further than without this PR).

Well my expectation is to fix all those NDK linking issues (and not just the obvious `libcxx`).
I don't think it makes sense to open another issue, as I'm pretty sure this is the same issue as in #298285.
As suggested there, it's related to the `lib64` path that doesn't exist anymore in the ndk.

I further debugged this, and found a different solution for it.
by adding:

```
    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib ]; then
      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib
    fi

    find toolchains -type d -name bin -or -name lib64 -or -name lib | while read dir; do
```

in the `patchElfBnaries` hook.

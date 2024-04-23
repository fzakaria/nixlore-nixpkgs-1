From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxrt: add static lib to output
Date: Tue, 23 Apr 2024 12:48:31 +0000
Message-ID: <306238.rc1576197061@nixpkgs.nixlore.dev>
In-Reply-To: <306238.patch.a8f4ac76d14e@nixpkgs.nixlore.dev>
References: <306238@nixpkgs.nixlore.dev> <306238.patch.a8f4ac76d14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306238#discussion_r1576197061
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation {
>      mkdir -p $out/include $out/lib
>      cp ../src/cxxabi.h $out/include
>      cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
> +    cp lib/libcxxrt.a $out/lib

Apologies, what I said in #305876 wasn't quite right; `stdenv.hostPlatform.extensions.library` will yield `.a` when targeting a static platform:
https://github.com/NixOS/nixpkgs/blob/65f3d712db1cb7227759c606c72f59c519c22413/lib/systems/default.nix#L126-L134

This means that `nix-build --arg crossSystem '{ system = "x86_64-freebsd13"; useLLVM = true; isStatic = true; }' -A libcxxrt` would[^1] yield a `libcxxrt` that has `lib/libcxxrt.a`.

[^1]: currently this fails with an unrelated error while building `libc`; `pkgsStatic.libcxxrt` for `x86_64-linux` also fails because `ld` cannot produce `lib/libcxxrt.so` (shared object) with `musl`'s `crtbeginT.o`

----

Given that the staticlib is relatively small, providing it even when `!hostPlatform.isStatic` seems reasonable to me (especially since `libc++.a` isn't gated on `isStatic`) but I'll defer to @alyssais on this.

If we do want `libcxxrt` to expose both the shared and static versions of the library I think the above should become something like:
```suggestion
    cp lib/libcxxrt${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
  '' + lib.optionalString stdenv.hostPlatform.hasSharedLibraries ''
    cp lib/libcxxrt${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
```

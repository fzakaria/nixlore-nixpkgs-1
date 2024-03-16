From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: link $lib/lib -> $lib/$targetConfig correctly and consistently
Date: Sat, 16 Mar 2024 12:52:50 +0000
Message-ID: <296219.rc1527169123@nixpkgs.nixlore.dev>
In-Reply-To: <296219.patch.b81284ec71a1@nixpkgs.nixlore.dev>
References: <296219@nixpkgs.nixlore.dev> <296219.patch.b81284ec71a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296219#discussion_r1527169123
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -196,6 +197,13 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
> [...]
>      mkdir -p "''${!outputLib}/''${targetConfig}/lib"
>    '' +
> +  # if cross-compiling, link from $lib/lib to $lib/${targetConfig}.
> +  # since native-compiles have $lib/lib as a directory (not a
> +  # symlink), this ensures that in every case we can assume that
> +  # $lib/lib contains the .so files
> +  lib.optionalString (with stdenv; targetPlatform.config != hostPlatform.config) ''
> +    ln -Ts "''${!outputLib}/''${targetConfig}/lib" $lib/lib

I'm trying to come up with any adverse side-effects...

I imagine that without this PR we can use some kind of `buildEnv`/`symlinkJoin` to generate FHS prefixes with cross-compilation tools that would somehow approximate what you get with ubuntu-like distributions?..

All in all, I don't see any reason not to merge this, but I lack familiarity with wrapper

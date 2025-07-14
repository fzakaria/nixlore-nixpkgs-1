From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages_15: fix gfortran & libstdcxx
Date: Mon, 14 Jul 2025 04:05:42 +0000
Message-ID: <424411.rc2203808394@nixpkgs.nixlore.dev>
In-Reply-To: <424411.rc2203790352@nixpkgs.nixlore.dev>
References: <424411@nixpkgs.nixlore.dev> <424411.rc2203790352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424411#discussion_r2203808394
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -726,6 +726,15 @@ stdenvNoCC.mkDerivation {
> [...]
>        echo "-stdlib=libc++" >> $out/nix-support/libcxx-ldflags
>      ''
> +    # GCC NG friendly libc++
> +    + optionalString (libcxx != null && libcxx.isGNU or false) ''
> +      for dir in ${getDev libcxx}/include/c++/*; do
> +        echo "-isystem $dir" >> $out/nix-support/libcxx-cxxflags
> +      done
> +      for dir in ${getDev libcxx}/include/c++/*/${targetPlatform.config}; do

https://github.com/gcc-mirror/gcc/blob/db3afff48fc7ed896b3dd17eb93f0cfe3cc41da8/libstdc%2B%2B-v3/acinclude.m4#L760-L810 well need to patch out this stuff. This can be a separate PR however, I relent :)

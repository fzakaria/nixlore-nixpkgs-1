From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Mon, 28 Oct 2024 23:22:11 +0000
Message-ID: <348905.rc1819887584@nixpkgs.nixlore.dev>
In-Reply-To: <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1819887584
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
> @@ -21,20 +21,32 @@ stdenv.mkDerivation rec {
> [...]
> +  env.BUILD_CFLAGS = "-DUSE_LTM";
> +  # Flags needed by libtomcrypt and dependent packages
> +  env.USER_CFLAGS = "-DLTM_DESC -DLTC_PTHREAD";
> +
>    preBuild = ''
>      makeFlagsArray+=(PREFIX=$out \
> -      CFLAGS="-DUSE_LTM -DLTM_DESC -DLTC_PTHREAD" \
> +      CFLAGS="$BUILD_CFLAGS $USER_CFLAGS" \

Nit: This particular flag would probably be better solved using `makeFlags` and the others likely too.

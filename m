From: "sjaeckel" <sjaeckel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Wed, 16 Oct 2024 09:47:10 +0000
Message-ID: <348905.rc1802763066@nixpkgs.nixlore.dev>
In-Reply-To: <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1802763066
X-GitHub-Login: sjaeckel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
> @@ -21,20 +21,29 @@ stdenv.mkDerivation rec {
> [...]
> +      CFLAGS="$CONFIG_CFLAGS" \
>        EXTRALIBS=\"-ltommath\" \
>        INSTALL_GROUP=$(id -g) \
>        INSTALL_USER=$(id -u))
>    '';
>  
> +  preFixup = ''
> +    sed -i "/^Cflags:/s|\$| $CONFIG_CFLAGS|" $out/lib/pkgconfig/libtomcrypt.pc

In the original version this is `Cflags: -I${includedir} @MPI_PROVIDERS_CFLAGS@`, but you maybe don't need the `-I${includedir}`!?

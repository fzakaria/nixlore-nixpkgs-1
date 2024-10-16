From: "deldotbrain" <deldotbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Wed, 16 Oct 2024 15:56:02 +0000
Message-ID: <348905.rc1803392682@nixpkgs.nixlore.dev>
In-Reply-To: <348905.rc1802763066@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.rc1802763066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1803392682
X-GitHub-Login: deldotbrain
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

As long as Nix is setting everything up for cc-wrapper, it's not technically required. I think it makes sense to ship a complete, self-contained pkg-config file anyway.

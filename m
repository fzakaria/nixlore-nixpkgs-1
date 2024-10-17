From: "deldotbrain" <deldotbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Thu, 17 Oct 2024 15:06:17 +0000
Message-ID: <348905.rc1804961382@nixpkgs.nixlore.dev>
In-Reply-To: <348905.rc1802763066@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.rc1802763066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1804961382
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

`sed` expressions will do that :laughing:

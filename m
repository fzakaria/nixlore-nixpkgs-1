From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtomcrypt: improve packaging
Date: Mon, 28 Oct 2024 23:20:39 +0000
Message-ID: <348905.rc1819886711@nixpkgs.nixlore.dev>
In-Reply-To: <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev> <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905#discussion_r1819886711
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
> @@ -21,20 +21,32 @@ stdenv.mkDerivation rec {
> [...]
>        EXTRALIBS=\"-ltommath\" \
>        INSTALL_GROUP=$(id -g) \
>        INSTALL_USER=$(id -u))
>    '';
>  
> +  preFixup = ''
> +    sed -i "/^Cflags:/s|\$| $USER_CFLAGS|" $out/lib/pkgconfig/libtomcrypt.pc
> +  '';

I couldn't parse this sed expression at a glance and you got the upstream maintainer confused with it too.

This will, at the very least, need an explanation what this intends to do ;)

You should also link the upstream issue about this so that other maintainers will know that upstream intends to fix this and that this could be removed again at some point.

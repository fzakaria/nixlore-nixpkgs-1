From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: fix cross-compilation for aarch64-linux
Date: Fri, 10 Jan 2025 16:16:33 +0000
Message-ID: <372148.rc1910604703@nixpkgs.nixlore.dev>
In-Reply-To: <372148.rc1910582699@nixpkgs.nixlore.dev>
References: <372148@nixpkgs.nixlore.dev> <372148.rc1910582699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372148#discussion_r1910604703
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -84,12 +84,19 @@ stdenv.mkDerivation rec {
> [...]
>        -e 's#all: shared static tools#all: shared tools#g' \
>        -e '/$(INSTALL) -m 644 $(LIB_STATIC) $(DESTDIR)$(libdir)/d' \
> -      -e '/$(INSTALL) -m 755 $(libdir)\/$(LIBGO_SHARED) $(DESTDIR)$(libdir)/d'
> +      -e '/$(INSTALL) -m 755 $(libdir)\/$(LIBGO_SHARED) $(DESTDIR)$(libdir)/d' \
> +      -e "s,pkg-config,$PKG_CONFIG,g"
> +    sed -i mk/common.mk \
> +      -e "s,objcopy,$OBJCOPY,g" \
> +      -e "s,ldconfig,true,g"

`--replace-fail objcopy '$(OBJCOPY')` then ;)

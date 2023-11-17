From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator-rs: init at 0.7.6
Date: Fri, 17 Nov 2023 20:43:27 +0000
Message-ID: <267371.rc1397868909@nixpkgs.nixlore.dev>
In-Reply-To: <267371.rc1392046755@nixpkgs.nixlore.dev>
References: <267371@nixpkgs.nixlore.dev> <267371.rc1392046755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371#discussion_r1397868909
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authenticator-rs/fix-install.patch b/pkgs/by-name/au/authenticator-rs/fix-install.patch
> @@ -0,0 +1,133 @@
> [...]
> +-	
> ++
> + 	# Install LOCALE files
> + 	rm -fr builddir/
> +-	meson builddir --prefix=/usr
> ++	meson setup --prefix=$(PREFIX) builddir
> + 	DESTDIR=../build-aux/i18n meson install -C builddir
> +-	cp -fr build-aux/i18n/usr $(DESTDIR)

This is removed in https://github.com/grumlimited/authenticator-rs/pull/138 in order to have the `meson install` line do the copy itself. We need to do that since the current working directory doesn't have `build-aux` when invoked by Nix.

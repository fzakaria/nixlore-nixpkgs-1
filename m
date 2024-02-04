From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: add mingw support
Date: Sun, 04 Feb 2024 19:57:11 +0000
Message-ID: <285875.rc1477429539@nixpkgs.nixlore.dev>
In-Reply-To: <285875.rc1477428851@nixpkgs.nixlore.dev>
References: <285875@nixpkgs.nixlore.dev> <285875.rc1477428851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285875#discussion_r1477429539
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/mingw-install-exe-file.patch b/pkgs/tools/compression/lzip/mingw-install-exe-file.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile.in
> ++++ b/Makefile.in
> +@@ -64,7 +64,7 @@ install-strip-compress : install-bin-strip install-info-compress install-man-com
> + 
> + install-bin : all
> + 	if [ ! -d "$(DESTDIR)$(bindir)" ] ; then $(INSTALL_DIR) "$(DESTDIR)$(bindir)" ; fi
> +-	$(INSTALL_PROGRAM) ./$(progname) "$(DESTDIR)$(bindir)/$(progname)"
> ++	$(INSTALL_PROGRAM) ./$(progname).exe "$(DESTDIR)$(bindir)/$(progname).exe"

> However, Automake cannot apply this rewriting to `configure` substitutions

There's no configure.ac, so the change probably doesn't work.

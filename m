From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: add mingw support
Date: Sun, 04 Feb 2024 19:51:44 +0000
Message-ID: <285875.rc1477428851@nixpkgs.nixlore.dev>
In-Reply-To: <285875.patch.6269f3116b5a@nixpkgs.nixlore.dev>
References: <285875@nixpkgs.nixlore.dev> <285875.patch.6269f3116b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285875#discussion_r1477428851
X-GitHub-Login: Artturin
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

```suggestion
+	$(INSTALL_PROGRAM) ./$(progname)$(EXEEXT) "$(DESTDIR)$(bindir)/$(progname)$(EXEEXT)"
```

https://www.gnu.org/software/automake/manual/html_node/EXEEXT.html

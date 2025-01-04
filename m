From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 04 Jan 2025 06:42:51 +0000
Message-ID: <369259.rc1902574173@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1902246413@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1902246413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902574173
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch b/pkgs/by-name/um/umu-launcher-unwrapped/makefile-installer-prefix.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile.in
> ++++ b/Makefile.in
> +@@ -90,7 +90,7 @@ umu-dist: $(OBJDIR)/.build-umu-dist
> + umu-dist-install: umu-dist
> + 	$(info :: Installing umu )
> + 	install -d $(DESTDIR)$(PYTHONDIR)/$(INSTALLDIR)
> +-	$(PYTHON_INTERPRETER)  -m installer --destdir=$(DESTDIR) $(OBJDIR)/*.whl
> ++	$(PYTHON_INTERPRETER)  -m installer --prefix=$(DESTDIR) $(OBJDIR)/*.whl

Probably not upstreamed, as it changes the behavior significantly, and I also don't want to mess with python build tooling more than I have to; but if someone has a better solution, then I can change it.

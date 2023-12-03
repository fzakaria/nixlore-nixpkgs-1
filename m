From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Sun, 03 Dec 2023 22:54:14 +0000
Message-ID: <270975.rc1413227969@nixpkgs.nixlore.dev>
In-Reply-To: <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev> <270975.patch.12c4c4977b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#discussion_r1413227969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/static-no-install-loadables-dir.patch b/pkgs/shells/bash/static-no-install-loadables-dir.patch
> @@ -0,0 +1,14 @@
> [...]
> +index 0b4df73a..1556d2b5 100644
> +--- Makefile.in
> ++++ Makefile.in
> +@@ -846,7 +846,9 @@ install:	.made installdirs
> + 		infodir=$(infodir) htmldir=$(htmldir) DESTDIR=$(DESTDIR) $@ )
> + 	-( cd $(DEFDIR) ; $(MAKE) $(MFLAGS) DESTDIR=$(DESTDIR) $@ )
> + 	-( cd $(PO_DIR) ; $(MAKE) $(MFLAGS) DESTDIR=$(DESTDIR) $@ )
> ++ifeq (,$(findstring -static,$(STATIC_LD)))

Can you try upstreaming this, too?

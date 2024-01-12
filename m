From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: 1.5.2 -> 1.6.1
Date: Fri, 12 Jan 2024 22:43:03 +0000
Message-ID: <280602.rc1450989908@nixpkgs.nixlore.dev>
In-Reply-To: <280602.patch.48ec5af9947e@nixpkgs.nixlore.dev>
References: <280602@nixpkgs.nixlore.dev> <280602.patch.48ec5af9947e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280602#discussion_r1450989908
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttyplot/default.nix b/pkgs/tools/misc/ttyplot/default.nix
> @@ -1,21 +1,20 @@
> [...]
> -
> -  buildPhase = ''
> -   ${stdenv.cc}/bin/cc ./ttyplot.c -lncurses -o ttyplot
> -  '';
> +  buildInputs = [
> +    pkg-config
> +    ncurses
> +  ];

@Lassulus now that the build phase uses `make` — great! —, the install phase probably should do too, in particular to also install the man page (which has a ton of non-trivial examples). The three relevant lines from the `Makefile` are:

```
MANPREFIX ?= $(PREFIX)/man
```
…and…
```
        install -d $(DESTDIR)$(MANPREFIX)/man1
        install -m644 ttyplot.1 $(DESTDIR)$(MANPREFIX)/man1
```

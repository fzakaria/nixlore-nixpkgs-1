From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 16:45:37 +0000
Message-ID: <309718.rc1594327271@nixpkgs.nixlore.dev>
In-Reply-To: <309718.rc1594316426@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev> <309718.rc1594316426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#discussion_r1594327271
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = "-DBSD -DUSE_READLINE";
> +  NIX_LDFLAGS = "-lreadline";
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "BINDIR=${placeholder "out"}/bin"
> +    "MANDIR=${placeholder "out"}/man1"

It's a make variable that is defaulted to `/usr/man/cat1`

From [Exploring the File System](https://www.krsaborio.net/linux/research/1995/install-guide-2.2.2/node116.html):

> *`/usr/man` 
> This directory contains the actual man pages. There are two subdirectories for every man page ``section'' (use the command man man for details). For example, `/usr/man/man1` contains the source (that is, the unformatted original) for man pages in section 1, and `/usr/man/cat1` contains the formatted man pages for section 1.*

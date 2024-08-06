From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Tue, 06 Aug 2024 13:23:57 +0000
Message-ID: <331580.rc1705534305@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019369@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1705534305
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -24,22 +23,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    installShellFiles
> -    pandoc
> -  ];
> +  nativeBuildInputs = lib.optionals withManpage [ pandoc ];
>  
>    makeFlags = [
>      "VERSION=${finalAttrs.version}"
> +    "DESTDIR=${placeholder "out"}"

> Let me open a PR obviating this:
> 
> [rfjakob/earlyoom#322](https://github.com/rfjakob/earlyoom/pull/322)
> 
> https://github.com/rfjakob/earlyoom/commit/c5a1799a5ff4b3fd3132d50a510e8c126933cf4a.patch

With the patch, it now installs to `$(DESTDIR)$(PREFIX)$(MAN1DIR)/earlyoom.1.gz` with `DESTDIR=$out PREFIX="" MAN1DIR=$(MANDIR)/man1`. We need to set `MANDIR=/../../../$man/share/man` to make it install to the expected place, which seems quite complicated. Is that intended?

From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 01 Aug 2024 09:53:23 +0000
Message-ID: <287852.rc1699868633@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1697767964@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1697767964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1699868633
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +, gdk-pixbuf
> +} @ initAttrs:
> +
> +{ name ? "${attrs.pname}-${attrs.version}"
> +
> +, factor-lang ? if enableUI then initAttrs.factor-lang else initAttrs.factor-no-gui
> +
> +, stdenv ? factor-lang.stdenv

I dropped it. This was residual from its early implementation.

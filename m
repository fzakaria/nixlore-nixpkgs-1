From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Tue, 30 Jul 2024 23:11:26 +0000
Message-ID: <287852.rc1697701926@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697701926
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +, factor-no-gui
> +, librsvg
> +, gdk-pixbuf
> +} @ initAttrs:
> +
> +{ name ? "${attrs.pname}-${attrs.version}"
> +
> +, factor-lang ? if enableUI then initAttrs.factor-lang else initAttrs.factor-no-gui

This change pleases `nixf-tidy` at the cost of slight inconsistence.

```suggestion
, factor-lang ? if enableUI then initAttrs.factor-lang else factor-no-gui
```
---
Changing `initAttrs.factor-lang` to `factor-lang` and do some renaming can please `nix-tify`.  Not sure if it is worth doing though.  One supports the renaming may argue that variable shadowing is bad.

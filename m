From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `pkgs/development/lisp*`
Date: Thu, 28 Mar 2024 03:30:17 +0000
Message-ID: <299241.rc1542267460@nixpkgs.nixlore.dev>
In-Reply-To: <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev> <299241.patch.60ebb1a450f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241#discussion_r1542267460
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new-obsolete/ql.nix b/pkgs/development/lisp-modules-new-obsolete/ql.nix
> @@ -224,14 +220,14 @@ let
> [...]
>    build = pkg:
>      let
>        builtPkg = build-asdf-system pkg;
>        withExtras = pkg //
> -                   (optionalAttrs
> -                     (hasAttr pkg.pname extras)
> +                   (lib.optionalAttrs
> +                     (lib.hasAttr pkg.pname extras)

Here's the added `lib.` to see how it feels (vs. the tool-assisted extraction present in other PRs.)

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 21:17:12 +0000
Message-ID: <420575.rc2205846212@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2205846212
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -750,21 +761,36 @@ let
> [...]
> +          optAttr = name: optionalAttrs (builtins.hasAttr name attrs) { ${name} = attrs.${name}; };
> +          # For convenience, include some useful attributes (if present) plus existing meta attrSet.
> +          nonMetaAttributes = [
> +            "name"
> +            "pname"
> +            "version"
> +          ];
> +          meta = foldl' (acc: x: acc // optAttr x) { } nonMetaAttributes // attrs.meta or { };

`intersectAttrs` is probably quicker, thanks to fewer calls.

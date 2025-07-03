From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 03 Jul 2025 17:55:26 +0000
Message-ID: <420575.rc2183407529@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2183407529
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -750,21 +759,36 @@ let
> [...]
> +          optAttr = name: lib.optionalAttrs (builtins.hasAttr name attrs) { "${name}" = attrs."${name}"; };
> +          # For convenience, include some useful attributes (if present) plus existing meta attrSet.
> +          nonMetaAttributes = [
> +            "name"
> +            "pname"
> +            "version"
> +          ];
> +          meta = lib.foldl' (acc: x: acc // optAttr x) { } nonMetaAttributes // (attrs.meta or { });

```suggestion
          meta = lib.foldl' (acc: x: acc // optAttr x) { } nonMetaAttributes // attrs.meta or { };
```

The `or` keyword has higher precedence than `//`.

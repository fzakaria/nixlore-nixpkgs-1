From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 22:06:17 +0000
Message-ID: <420575.rc2471189027@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2471189027
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -809,19 +810,34 @@ let
> [...]
> +            "vendor"
> +          ];
> +          nixMeta = (filterAttrs (n: _: (elem n preserveMetaFields)) meta);
> +          nixMetaJSON = builtins.toJSON nixMeta;
> +          nixMetaJSONContext = builtins.getContext nixMetaJSON;
> +        in
> +        assert assertMsg (nixMetaJSONContext == { })
> +          "String context not allowed in nixMeta of ${attrs.pname or attrs.name}-${attrs.version or "none"}: ${builtins.toJSON nixMetaJSONContext}";

```suggestion
          "String context not allowed in nixMeta of ${attrs.name or (attrs.pname + "-" + attrs.version or "none")}: ${builtins.toJSON nixMetaJSONContext}";
```

`name` is usually `${pname}-${version}`, but may contain additional information worth printing (e.g., interpreter version for a Python package) -- as such, that would be the ideal thing to use, falling back to `${pname}-${version}` (substituting `version` with `"none"` when that is missing) if `name` is unavailable.

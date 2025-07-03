From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 03 Jul 2025 17:54:09 +0000
Message-ID: <420575.rc2183405152@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2183405152
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -750,21 +759,36 @@ let
> [...]
> -          cmakeFlags = makeCMakeFlags attrs;
> -          mesonFlags = makeMesonFlags attrs;
> -        }
> -      );
> +      derivationArg =
> +        let
> +          # Get attrSet containing key-value only if key exists, otherwise get empty attrSet.
> +          optAttr = name: lib.optionalAttrs (builtins.hasAttr name attrs) { "${name}" = attrs."${name}"; };

```suggestion
          optAttr = name: lib.optionalAttrs (builtins.hasAttr name attrs) { ${name} = attrs.${name}; };
```

No need for string interpolation here.

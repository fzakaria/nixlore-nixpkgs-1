From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: add mkStructuredType
Date: Mon, 08 Sep 2025 17:51:03 +0000
Message-ID: <372501.rc2330933021@nixpkgs.nixlore.dev>
In-Reply-To: <372501.patch.c5cdad7dd4cc@nixpkgs.nixlore.dev>
References: <372501@nixpkgs.nixlore.dev> <372501.patch.c5cdad7dd4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372501#discussion_r2330933021
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -118,27 +118,39 @@ optionalAttrs allowAliases aliases
> [...]
> +        str
> +        path
> +        (attrsOf valueType)
> +        (listOf valueType)
> +      ];
> +      valueType = (nullOr baseType) // {
> +        description = "${typeName} value";
> +      };

There are some types that either does not have nulls, would it be useful to have a toggle? Or maybe something to be able to disable null at root (like for toml and maybe cdn?), but keep nullability further down into the structure?

```suggestion
  mkStructuredType =
    {
      typeName,
      nullable ? true,
    }:
    let
      baseType = oneOf [
        bool
        int
        float
        str
        path
        (attrsOf valueType)
        (listOf valueType)
      ];
      valueType = (if nullable then nullOr baseType else baseType) // {
        description = "${typeName} value";
      };
```

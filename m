From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 18:44:15 +0000
Message-ID: <305981.rc1578357298@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578357298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
> [...]
> +      phpFile = x: "<?php\n" + x;
> +      buildPhpExpression = x:
> +        let
> +          type = builtins.typeOf x;
> +          value =
> +            if type == "int"
> +            then "${toString x}"
> +            else if type == "bool"

Here's my recommendation for this:

```nix
value = {
  int = toString x;
  bool = if x then "true" else "false";
  # ...
}.${type} or (throw "incompatible php value type: ${type}";
```

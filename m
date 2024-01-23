From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: add package option
Date: Tue, 23 Jan 2024 02:58:04 +0000
Message-ID: <283059.rc1462669623@nixpkgs.nixlore.dev>
In-Reply-To: <283059.patch.6638cf69fe24@nixpkgs.nixlore.dev>
References: <283059@nixpkgs.nixlore.dev> <283059.patch.6638cf69fe24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283059#discussion_r1462669623
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
> @@ -12,6 +12,16 @@ in
> [...]
> +      type = types.package;
> +      default = pkgs.corectrl;
> +      description = lib.mdDoc ''
> +        The `corectrl` derivation to use. Useful for
> +        overriding the configuration options used
> +        for the package.
> +      '';
> +    };

```suggestion
    package = mkPackageOption pkgs "corectrl" { };
```

If you want to keep

> Useful for overriding the configuration options used for the package.

as well, use the following instead:

```suggestion
    package = mkPackageOption pkgs "corectrl" {
      extraDescription = "Useful for overriding the configuration options used for the package.";
    };
```

We usually prefer the use of the shorthand function `mkPackageOption` for `package` options over having to manually repeat the very same `mkOption` structure in way too many places in nixpkgs.

You also have a failing ci check because you didn't set `defaultText = literalExpression "pkgs.corectrl";`.

`mkPackageOption` on the other hand, just does this for you.

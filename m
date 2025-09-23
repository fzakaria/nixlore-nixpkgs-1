From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 23 Sep 2025 23:08:35 +0000
Message-ID: <409010.rc2373646120@nixpkgs.nixlore.dev>
In-Reply-To: <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev> <409010.patch.56f680d91546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#discussion_r2373646120
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -212,6 +212,42 @@ let
>        '';
>      };
>  
> +    mirrors = mkOption {
> +      type = types.attrsOf (types.listOf types.str);

Only make `hashedMirrors` customisable, and set the default using the module system. Other code needs adjustments.

```suggestion
    hashedMirrors = mkOption {
      type = types.listOf types.str;
      default = [ "https://tarballs.nixos.org" ];
```

Description should mention https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/copy-tarballs.pl

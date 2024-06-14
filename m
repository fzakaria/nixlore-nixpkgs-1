From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 23:15:37 +0000
Message-ID: <319516.rc1640438320@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640438320
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -1,123 +1,152 @@
> [...]
> -      default = {};
> +    extraArgs = lib.mkOption {
> +      description = ''
> +        Extra command line arguments to pass to `wstunnel`.
> +        Attributes of the form `argName = true;` will be translated to `--argName`,
> +        and `argName = \"value\"` to `--argName value`.
> +      '';
> +      type = with lib.types; attrsOf (either str bool);

If you decide to go for the `lib.cli.toGNUCommandLineShell` thing, this can be expanded to allow for more types (I'm working on making this a `formats.cli` thing, but it's not finished yet).

```suggestion
      type = with lib.types; let
        atomType = nullOr (oneOf [ str int float bool package ]);
      in attrsOf (either atomType (listOf atomType));
```

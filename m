From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Sat, 15 Feb 2025 06:16:00 +0000
Message-ID: <376834.rc1957050506@nixpkgs.nixlore.dev>
In-Reply-To: <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev> <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#discussion_r1957050506
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -0,0 +1,114 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib;
> +let

```suggestion
let
  inherit (lib)
    getBin
    hasPrefix
    literalExpression
    mkBefore
    mkEnableOption
    mkIf
    mkOption
    mkPackageOption
    optionalString
    types
    ;
```
Bit of a nit, but `with lib`; is generally recommend against nowadays for new modules

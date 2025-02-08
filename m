From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 14:39:53 +0000
Message-ID: <380046.rc1947837201@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947837201
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib;
> +let

Global usage of `with lib;` is an anti-pattern, because you cannot be aware of what lib imports and what it shadows.

Instead, explicitly inherit from lib what you need:

```suggestion
let
  inherit (lib)
    mkEnableOption
    mkPackageOption
    mkOption
    types
    ;
```

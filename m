From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 21:36:23 +0000
Message-ID: <347797.rc1882919893@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1882919893
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,525 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  inherit (lib)

You could probably slim down on some of the other `types.`/`lib.` usages by adding them to an inherit - it makes it much easier to read if it's just a small suffix rather than a lot of repetition across options. I'm thinking primarily stuff like `types.str`, `types.nullOr` etc. They can be replaced with:
```nix
let
  inherit (lib.types)
    str
    nullOr
    ;
in
```
at the top.

From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 23:35:00 +0000
Message-ID: <347797.rc1883031801@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1882919893@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1882919893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1883031801
X-GitHub-Login: maevii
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

This module uses a lot of different types, so the list would need to be pretty large and clutter the top of the file more than I'd like:
```nix
let
  inherit (lib.types)
    int
    ints
    str
    lines
    path
    bool
    submodule
    attrsOf
    nullOr
    oneOf
    listOf
    ;
in
```
It also uses a few custom `semanticTypes`, and declaring `types` explicitly makes it unambiguous where everything comes from.

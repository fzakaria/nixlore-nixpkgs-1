From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 11 Feb 2024 01:06:02 +0000
Message-ID: <287399.rc1485399942@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485398211@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485398211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485399942
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -1,104 +1,28 @@
>  { config, lib, pkgs, ... }:
>  
>  let
> -  inherit (lib) mdDoc mkEnableOption mkIf mkOption types;
> +  inherit (lib) mkEnableOption mkIf mkOption types;
>    cfg = config.services.logiops;
> +  format = pkgs.formats.logiops { };

It's supposed to be `pkgs.formats.libconfig`. Libconfig is the configuration language of choice that is used to configure `logiops` (https://github.com/PixlOne/logiops/wiki/Configuration)

From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Fri, 12 Apr 2024 13:17:23 +0000
Message-ID: <303429.rc1562539544@nixpkgs.nixlore.dev>
In-Reply-To: <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1562539544
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -11,86 +9,122 @@ let
> [...]
> -          Targets are downloaded to ${downloadDir} by default and are
> -          accessible to users in the "aria2" group.
> -        '';
> -      };
> -      openPorts = mkOption {
> -        type = types.bool;
> +      enable = lib.mkEnableOption (lib.mdDoc ''
> +        Whether or not to enable the headless Aria2 daemon service.

`mkEnableOption` already adds `Whether or not to enable` and a final `.`.

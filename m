From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Sat, 09 Dec 2023 20:01:37 +0000
Message-ID: <271030.rc1421564199@nixpkgs.nixlore.dev>
In-Reply-To: <271030.patch.dece72548ee0@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.patch.dece72548ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1421564199
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nixseparatedebuginfod.nix b/nixos/modules/services/development/nixseparatedebuginfod.nix
> @@ -0,0 +1,94 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.nixseparatedebuginfod;
> +  url = "127.0.0.1:${toString cfg.port}";
> +  recentNix = lib.lists.findFirst

I'd highly recommend to use a proper assert and a `cfg.package` rather than a "too smart" logic that could be surprising to the user.

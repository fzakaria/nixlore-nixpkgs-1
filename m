From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Add support for individual options per server + nixfmt
Date: Thu, 28 Mar 2024 13:55:25 +0000
Message-ID: <299763.rc1543025528@nixpkgs.nixlore.dev>
In-Reply-To: <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
References: <299763@nixpkgs.nixlore.dev> <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299763#discussion_r1543025528
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -12,11 +12,14 @@ let
> [...]
> -      "initstepslew ${toString cfg.initstepslew.threshold} ${concatStringsSep " " cfg.servers}"
> +    ${concatMapStringsSep "\n" (
> +      server: "server " + server + " " + cfg.serverOption + optionalString (cfg.enableNTS) " nts"
> +    ) cfg.servers}
> +
> +    ${optionalString (cfg.initstepslew.enabled && (cfg.servers != [ ]))
> +      "initstepslew ${toString cfg.initstepslew.threshold} ${
> +        concatMapStringsSep " " (server: builtins.elemAt (lib.splitString " " server) 0) cfg.servers

Added the map -> slice[0] to ignore leftover arguments

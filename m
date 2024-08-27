From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Add support for individual options per server + nixfmt
Date: Tue, 27 Aug 2024 18:21:28 +0000
Message-ID: <299763.rc1733332419@nixpkgs.nixlore.dev>
In-Reply-To: <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
References: <299763@nixpkgs.nixlore.dev> <299763.patch.7792ad992de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299763#discussion_r1733332419
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -12,11 +12,14 @@ let
> [...]
>    configFile = pkgs.writeText "chrony.conf" ''
> -    ${concatMapStringsSep "\n" (server: "server " + server + " " + cfg.serverOption + optionalString (cfg.enableNTS) " nts") cfg.servers}
> -
> -    ${optionalString
> -      (cfg.initstepslew.enabled && (cfg.servers != []))
> -      "initstepslew ${toString cfg.initstepslew.threshold} ${concatStringsSep " " cfg.servers}"
> +    ${concatMapStringsSep "\n" (
> +      server: "server " + server + " " + cfg.serverOption + optionalString (cfg.enableNTS) " nts"

`nts` is also a `serverOption`. If `serverOption` is a list of strings, `enableNTS` is redundant. If `serverOption` is an enum, `enableNTS` is strange because `nts` is a per-server option in chrony but we treat it as a "global" option (i.e. it will apply to either all servers or no servers)

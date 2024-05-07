From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Tue, 07 May 2024 13:14:10 +0000
Message-ID: <309084.rc1592462301@nixpkgs.nixlore.dev>
In-Reply-To: <309084.patch.c97130570c06@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev> <309084.patch.c97130570c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#discussion_r1592462301
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -13,7 +13,14 @@ let
>      };
>    } // cfg.extraConfig;
>  
> +  jsonFormat = pkgs.formats.json { };
> +  enabledServices = attrValues (filterAttrs (_: svc: svc.enable) cfg.services);
> +  servicesCfg = jsonFormat.generate "consul-services.json" {
> +    services = map (filterAttrs (k: _: k != "enable")) enabledServices;

I'll note that this can be a bit of a footgun. Consul will fail to start if there's a service config that doesn't match its expectations. There's maybe no way around this, but anybody coming later to add an option that consul doesn't like will need to exclude it here too.

From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Thu, 09 May 2024 04:40:46 +0000
Message-ID: <309084.rc1594955036@nixpkgs.nixlore.dev>
In-Reply-To: <309084.rc1592462301@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev> <309084.rc1592462301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#discussion_r1594955036
X-GitHub-Login: mjm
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

I'm not deeply attached to having the `enable` property if we're worried that sets a precedent for adding Nix-only options here, but I'm not sure how likely that is tbh.

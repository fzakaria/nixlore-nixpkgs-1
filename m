From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: skip config validation when it's impossible to validate
Date: Sun, 19 May 2024 02:57:29 +0000
Message-ID: <312785.rc1605933902@nixpkgs.nixlore.dev>
In-Reply-To: <312785.patch.100c1501e12b@nixpkgs.nixlore.dev>
References: <312785@nixpkgs.nixlore.dev> <312785.patch.100c1501e12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312785#discussion_r1605933902
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -97,7 +97,12 @@ in {
>  
>        serviceConfig = let
>          conf = if cfg.configFile == null
> -               then prettyJSON cfg.configuration
> +               then
> +                 # Config validation may fail when using extraFlag = [ "-config.expand-env=true" ].
> +                 # To work around this, we simply skip it when extraFlags is not empty.
> +                 if cfg.extraFlag == []

This doesn't eval, I think it should be `extraFlags`

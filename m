From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 07:38:52 +0000
Message-ID: <354032.rc2068068069@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2068068069
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -128,18 +132,18 @@ let
> [...]
>  
> -  managementConfig = recursiveUpdate defaultSettings cfg.settings;
> +  managementConfig = recursiveUpdate defaultSettings cfg.management.settings;
>  
>    managementFile = settingsFormat.generate "config.json" managementConfig;
>  
> -  cfg = config.services.netbird.server.management;
> +  cfg = config.services.netbird.server;

why did you make this change? you only use cfg as cfg.management in this file, as far as I could see.

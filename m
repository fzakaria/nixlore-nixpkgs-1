From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 14:50:47 +0000
Message-ID: <354032.rc2071729900@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068068069@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068068069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2071729900
X-GitHub-Login: PatrickDaG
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

Oh sorry. I think missunderstood you're comment. I was using `cfg.relay` at two locations. But I just changed that just now because it seemed like a bad idea.

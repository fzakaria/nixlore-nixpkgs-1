From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 07:48:27 +0000
Message-ID: <354032.rc2068083297@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2068083297
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -220,95 +224,93 @@ in
> [...]
> +          TrustedHTTPProxiesCount = 0;
> +          TrustedPeers = [ "0.0.0.0/0" ];
> +        };
>  
> -          Datadir = "''${stateDir}/data";
> -          DataStoreEncryptionKey = "genEVP6j/Yp2EeVujm0zgqXrRos29dQkpvX0hHdEUlQ=";
> -          StoreConfig = { Engine = "sqlite"; };
> +        Datadir = "/var/lib/netbird-mgmt/data";

why did you hardcode this here when the stateDir variable is set and still used in other places in this module?

From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 12:18:09 +0000
Message-ID: <354032.rc2071531871@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068083297@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068083297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2071531871
X-GitHub-Login: PatrickDaG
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

just an oversight. Should be fixed.

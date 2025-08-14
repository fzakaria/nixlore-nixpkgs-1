From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Thu, 14 Aug 2025 10:35:41 +0000
Message-ID: <354032.rc2276247754@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2272427691@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2272427691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2276247754
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -220,95 +222,92 @@ in
> [...]
> +          TrustedPeers = [ "0.0.0.0/0" ];
> +        };
>  
> -          Datadir = "''${stateDir}/data";
> -          DataStoreEncryptionKey = "genEVP6j/Yp2EeVujm0zgqXrRos29dQkpvX0hHdEUlQ=";
> -          StoreConfig = { Engine = "sqlite"; };
> +        Datadir = "${stateDir}/data";
> +        DataStoreEncryptionKey = "genEVP6j/Yp2EeVujm0zgqXrRos29dQkpvX0hHdEUlQ=";

NetBird already natively supports loading this encryption key from a file, with `DataStoreEncryptionKey._secret` set to an arbitrary path.

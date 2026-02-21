From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Sat, 21 Feb 2026 07:23:24 +0000
Message-ID: <488057.rc2835938535@nixpkgs.nixlore.dev>
In-Reply-To: <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r2835938535
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221072324.PxAQilb5ousKXUW2VNwecC-gYrHPu7C_gVPLATgV8wI@z>

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -436,6 +445,11 @@ in
>          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
>            config.services.redis.servers.immich.group
>          ];
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";

Were these tested against the machine-learning service too? The PR description says "immich-server does not require /proc access", but I know some Python/ONNX runtime can sometimes poke at proc for hardware detection.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 13 Apr 2026 17:19:14 +0000
Message-ID: <488057.rc3074656019@nixpkgs.nixlore.dev>
In-Reply-To: <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3074656019
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260413171914.FKpMquseKHjEm-niCHVMpgWpQMal_nvhAbholkS2Jeg@z>

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -436,6 +445,11 @@ in
>          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
>            config.services.redis.servers.immich.group
>          ];
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ReadWritePaths = [
> +          "${cfg.mediaLocation}"

```suggestion
          cfg.mediaLocation
```

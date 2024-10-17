From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: do not set services.redis.servers.immich.user
Date: Thu, 17 Oct 2024 08:42:05 +0000
Message-ID: <345126.rc1804358585@nixpkgs.nixlore.dev>
In-Reply-To: <345126.patch.04e39de6eb23@nixpkgs.nixlore.dev>
References: <345126@nixpkgs.nixlore.dev> <345126.patch.04e39de6eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345126#discussion_r1804358585
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -281,6 +280,12 @@ in
>          RuntimeDirectory = "immich";
>          User = cfg.user;
>          Group = cfg.group;
> +        # ensure that immich-server has permission to connect to the redis socket.
> +        SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
> +          # the redis module uses services.redis.servers.*.user for the group name
> +          # as well as the user name.
> +          config.services.redis.servers.immich.user

```suggestion
          config.services.redis.servers.immich.group
```

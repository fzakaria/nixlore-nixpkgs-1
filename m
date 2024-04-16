From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Tue, 16 Apr 2024 14:20:06 +0000
Message-ID: <268133.rc1567451254@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1567451254
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,182 @@
> [...]
> +          RestartSec = 5;
> +          WorkingDirectory = cfg.package;
> +          User = cfg.user;
> +          Group = cfg.group;
> +          RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +          MemoryDenyWriteExecute = false;
> +          LoadCredential = lib.optional (cfg.redis.enable && cfg.redis.passwordFile != null) "REDIS_PASSWORD:${cfg.redis.passwordFile}";
> +          ExecStart = mkDefault "${cfg.package}/bin/db-rest";

```suggestion
          ExecStart = mkDefault lib.getExe cfg.package;
```

Slightly more robust, but not required

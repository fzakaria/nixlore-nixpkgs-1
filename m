From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 05:27:38 +0000
Message-ID: <307074.rc1581735519@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581735519
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
> @@ -0,0 +1,64 @@
> [...]
> +let
> +  cfg = config.services.temp-throttle;
> +  configFile = with builtins;
> +    "MAX_TEMP=" + toString cfg.max_temp + "\n" +
> +    (if cfg.interval  != null then "INTERVAL="  + toString cfg.interval + "\n" else "") +
> +    (if cfg.temp_file != null then "TEMP_FILE=" + cfg.interval          + "\n" else "") +
> +    (if cfg.core      != null then "CORE="      + toString cfg.core     + "\n" else "") +
> +    (if cfg.log_file  != null then "LOG_FILE="  + cfg.interval          + "\n" else "")

1. Use string interpolation, e.g. `MAX_TEMP=${cfg.max_temp}`.
2. Use `lib.optionalString` instead of `if … then … else ""`.

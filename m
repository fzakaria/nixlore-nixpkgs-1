From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Thu, 18 Dec 2025 23:44:21 +0000
Message-ID: <423867.rc2633037953@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633037953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,693 @@
> [...]
> +    STORE_GEODATA = "true";
> +    APPLICATION_PROTOCOL = "http";
> +    TIME_ZONE = config.time.timeZone; # otherwise upstream forces it to Europe/London
> +    DOMAIN = cfg.localDomain;
> +    APPLICATION_HOSTS = "127.0.0.1,::1,${cfg.localDomain}";
> +
> +    BOOTSNAP_CACHE_DIR = "/var/cache/dawarich/precompile";
> +    LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";

```suggestion
    LD_PRELOAD = "${lib.getLib pkgs.jemalloc}/lib/libjemalloc.so";
```

From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Sat, 26 Apr 2025 23:52:45 +0000
Message-ID: <401723.rc2061846329@nixpkgs.nixlore.dev>
In-Reply-To: <401723.rc2061589174@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.rc2061589174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2061846329
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -13,36 +13,23 @@
> [...]
>    src = fetchFromGitHub rec {
>      owner = "ClickHouse";
>      repo = "ClickHouse";
>      rev = "v${version}-lts";
>      fetchSubmodules = true;
>      name = "clickhouse-${rev}.tar.gz";
> -    hash = "sha256-xIqn1cRbuD3NpUC2c7ZzvC8EAmg+XOXCkp+g/HTdIc0=";
> +    hash = "sha256-WajMKXrWv5oqhTuQLbY1tBDTtII5oeErNyB5fwkWKfs=";

fails for me with
```
error: hash mismatch in fixed-output derivation '/nix/store/24ygmss1mxwcrygjcp8688hyd5jn1br0-clickhouse-v25.3.3.42-lts.tar.gz.drv':
         specified: sha256-WajMKXrWv5oqhTuQLbY1tBDTtII5oeErNyB5fwkWKfs=
            got:    sha256-VYT6Rnq7LaV9fZc4LJ9YtbWQDgEARYok8MjVfg8itIg=
error: 1 dependencies of derivation '/nix/store/9z9bl60z5hpgqw9rs2d6gdh5rhqfzwif-clickhouse-25.3.3.42.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hpjxc72qy3g4bdndvggkly60s1lwr04z-review-shell.drv' failed to build
```

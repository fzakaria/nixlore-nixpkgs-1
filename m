From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2024-08-20 -> 2024-08-21; nixos/hydra: use configured compression in hydra-compress-logs service
Date: Sun, 18 Aug 2024 16:00:06 +0000
Message-ID: <333212.rc1721009008@nixpkgs.nixlore.dev>
In-Reply-To: <333212.patch.771ee692b303@nixpkgs.nixlore.dev>
References: <333212@nixpkgs.nixlore.dev> <333212.patch.771ee692b303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333212#discussion_r1721009008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -500,10 +501,15 @@ in
> [...]
> +      { path = [ pkgs.bzip2 pkgs.zstd ];
>          script =
>            ''
> -            find /var/lib/hydra/build-logs -type f -name "*.drv" -mtime +3 -size +0c | xargs -r bzip2 -v -f
> +            set -eou pipefail
> +            compression=$(sed -nr 's/compress_build_logs_compression = ()/\1/p' ${baseDir}/hydra.conf)
> +            if [[ $compression == zstd ]]; then
> +              compression=zstd --rm

```suggestion
              compression="zstd --rm"
```

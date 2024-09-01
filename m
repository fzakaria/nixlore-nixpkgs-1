From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hydra: 2024-08-20 -> 0-unstable-2024-08-27
Date: Sun, 01 Sep 2024 10:25:02 +0000
Message-ID: <338097.rc1740048559@nixpkgs.nixlore.dev>
In-Reply-To: <338097.patch.0c454e93171f@nixpkgs.nixlore.dev>
References: <338097@nixpkgs.nixlore.dev> <338097.patch.0c454e93171f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338097#discussion_r1740048559
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -500,10 +501,15 @@ in
> [...]
>      systemd.services.hydra-compress-logs =
> -      { path = [ pkgs.bzip2 ];
> +      { path = [ pkgs.bzip2 pkgs.zstd ];
>          script =
>            ''
> -            find /var/lib/hydra/build-logs -type f -name "*.drv" -mtime +3 -size +0c | xargs -r bzip2 -v -f
> +            set -eou pipefail
> +            compression=$(sed -nr 's/compress_build_logs_compression = ()/\1/p' ${baseDir}/hydra.conf)

We need a default value when `compress_build_logs_compression` is not configured.

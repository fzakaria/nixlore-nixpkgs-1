From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: fix hydra-compress-logs choking up on quoting when using zstd
Date: Tue, 10 Dec 2024 17:18:01 +0000
Message-ID: <363980.rc1878508291@nixpkgs.nixlore.dev>
In-Reply-To: <363980.patch.eb46f107af50@nixpkgs.nixlore.dev>
References: <363980@nixpkgs.nixlore.dev> <363980.patch.eb46f107af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363980#discussion_r1878508291
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -520,7 +520,9 @@ in
>              elif [[ $compression == zstd ]]; then
>                compression="zstd --rm"
>              fi
> -            find ${baseDir}/build-logs -type f -name "*.drv" -mtime +3 -size +0c -print0 | xargs -0 -r "$compression" --force --quiet
> +            # intential here

```suggestion
            # intentional here
```

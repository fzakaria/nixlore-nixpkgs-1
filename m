From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: fix race condition in hydra-compress-logs
Date: Mon, 17 Mar 2025 14:53:43 +0000
Message-ID: <390685.rc1998940115@nixpkgs.nixlore.dev>
In-Reply-To: <390685.patch.588f41bef0e1@nixpkgs.nixlore.dev>
References: <390685@nixpkgs.nixlore.dev> <390685.patch.588f41bef0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390685#discussion_r1998940115
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -520,7 +520,7 @@ in
>              elif [[ $compression == zstd ]]; then
>                compressionCmd=(zstd --rm)
>              fi
> -            find ${baseDir}/build-logs -type f -name "*.drv" -mtime +3 -size +0c -print0 | xargs -0 -r "''${compressionCmd[@]}" --force --quiet
> +            find ${baseDir}/build-logs -ignore_readdir_race -type f -name "*.drv" -mtime +3 -size +0c -print0 | xargs -0 -r "''${compressionCmd[@]}" --force --quiet

Docs: https://www.gnu.org/software/findutils/manual/html_node/find_html/Directories.html#index-_002dignore_005freaddir_005frace

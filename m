From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: Parallelise compression
Date: Mon, 10 Feb 2025 20:13:19 +0000
Message-ID: <380948.rc1949815895@nixpkgs.nixlore.dev>
In-Reply-To: <380948.rc1949801209@nixpkgs.nixlore.dev>
References: <380948@nixpkgs.nixlore.dev> <380948.rc1949801209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380948#discussion_r1949815895
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -10,14 +10,15 @@ compressManPages() {
> [...]
>      do
>          if gzip -c -n "$f" > "$f".gz; then
>              rm "$f"
>          else
>              rm "$f".gz
>          fi
> -    done
> +    done' --

The intention is to terminate option processing for the shell. The path names are passed as arguments by `xargs` and without `--` arguments with a leading `-` would be interpreted as options.

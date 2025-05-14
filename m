From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: optimize, use multiple cores
Date: Wed, 14 May 2025 07:36:40 +0000
Message-ID: <406922.rc2088276308@nixpkgs.nixlore.dev>
In-Reply-To: <406922.patch.8d022c6c7c57@nixpkgs.nixlore.dev>
References: <406922@nixpkgs.nixlore.dev> <406922.patch.8d022c6c7c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406922#discussion_r2088276308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -10,14 +10,13 @@ compressManPages() {
> [...]
> +        if gzip -c -n "{}" > "{}.gz"; then
> +            rm "{}"
>          else
> -            rm "$f".gz
> +            rm "{}.gz"
>          fi
> -    done
> +    '

So this shell wouldn't be needed.

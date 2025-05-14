From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: optimize, use multiple cores
Date: Wed, 14 May 2025 07:37:50 +0000
Message-ID: <406922.rc2088278658@nixpkgs.nixlore.dev>
In-Reply-To: <406922.rc2088275124@nixpkgs.nixlore.dev>
References: <406922@nixpkgs.nixlore.dev> <406922.rc2088275124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406922#discussion_r2088278658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
> @@ -10,14 +10,13 @@ compressManPages() {
> [...]
>      find "$dir"/share/man/ -type f -a '!' -regex '.*\.\(bz2\|gz\|xz\)$' -print0 \
> -        | while IFS= read -r -d $'\0' f
> -    do
> -        if gzip -c -n "$f" > "$f".gz; then
> -            rm "$f"
> +    | xargs -0 -P "$NIX_BUILD_CORES" -I {} sh -c '
> +        if gzip -c -n "{}" > "{}.gz"; then
> +            rm "{}"

If it throws an actual error we might actually want to know about it why. The most likely cause I would see is disk full and I don't thing we want to ignore that error.

From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Mon, 07 Jul 2025 21:26:06 +0000
Message-ID: <420978.rc2191035282@nixpkgs.nixlore.dev>
In-Reply-To: <420978.rc2191007613@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev> <420978.rc2191007613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#discussion_r2191035282
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -19,6 +19,12 @@ curl=(
>  )
>  
>  if ! [ -f "$SSL_CERT_FILE" ]; then
> +    for prefetchHash in $prefetchHashes; do

```bash
exec {fd}< <(printf "%s" "$prefetchHashes")
readarray -u $fd -d " " -t prefetchHashes
exec {fd}<&-
for prefetchHash in "${prefetchHashes[@]}" do
```
Should work properly without being *too* unreadable. I feel like there should be a more straightforward way, but I'm not seeing it.

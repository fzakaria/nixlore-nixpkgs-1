From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Mon, 07 Jul 2025 21:41:34 +0000
Message-ID: <420978.rc2191052174@nixpkgs.nixlore.dev>
In-Reply-To: <420978.rc2191007613@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev> <420978.rc2191007613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#discussion_r2191052174
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -19,6 +19,12 @@ curl=(
>  )
>  
>  if ! [ -f "$SSL_CERT_FILE" ]; then
> +    for prefetchHash in $prefetchHashes; do

How about just using `__structuredAttrs` to get `prefetchHashes` passed through as a bash array directly?

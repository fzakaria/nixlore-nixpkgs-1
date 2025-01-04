From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 01:01:57 +0000
Message-ID: <370752.rc1902257263@nixpkgs.nixlore.dev>
In-Reply-To: <370752.patch.a88130c925c3@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev> <370752.patch.a88130c925c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#discussion_r1902257263
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
> @@ -20,7 +20,18 @@ buildNpmPackage {
> [...]
>  
> -  npmDepsHash = "sha256-3+XeXK3VGIs4Foi9iW9Kho/Y0JsTQZ7p+582MPgdH1A=";
> +  npmDepsHash = "sha256-lQmoemIxzy2biu80UTR2eA+KJBeXWPh0xZRs/1of0eo=";
> +
> +  patches = [
> +    # Use modern version of `ajv` instead of the four year old default in 13.29.1
> +    (fetchpatch {
> +      name = "ajv 6.2.6 -> 8.1.1";

I don't think we should have a space in a derivation's name.

I was thinking of something like `bump-ajv.patch`

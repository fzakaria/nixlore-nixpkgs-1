From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add patchutils to nativeBuildInputs
Date: Mon, 01 Jul 2024 20:58:42 +0000
Message-ID: <323824.rc1661534974@nixpkgs.nixlore.dev>
In-Reply-To: <323824.rc1661509257@nixpkgs.nixlore.dev>
References: <323824@nixpkgs.nixlore.dev> <323824.rc1661509257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323824#discussion_r1661534974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/tests.nix b/pkgs/build-support/fetchpatch/tests.nix
> @@ -7,7 +7,7 @@ in
>  {
>    simple = testers.invalidateFetcherByDrvHash fetchpatch {
>      url = "https://github.com/facebook/zstd/pull/2724/commits/e1f85dbca3a0ed5ef06c8396912a0914db8dea6a.patch";
> -    sha256 = if isFetchpatch2 then "sha256-01BrkHLye4KOdqCw3tv7AJzIF6578pl2fl270TJFTmw=" else "sha256-PuYAqnJWAE+L9bsroOnnBGJhERW8LHrGSLtIEkKU9vg=";
> +    sha256 = if isFetchpatch2 then "sha256-w4yU0wt64d0WkuBQPeGf8vn5TH6qSBJvNIgka9QK+/Q=" else "sha256-PuYAqnJWAE+L9bsroOnnBGJhERW8LHrGSLtIEkKU9vg=";

It's not something in Nix or Nixpkgs, because `nix run nix/2.5.1 -- --store ~/nix_2_8 build nixpkgs/41877098f3ac00295a2a9d5e5846201b969a689b#tests.fetchpatch2.simple` behaves the same.

We could add `file://`-based tests in addition to "mirror" the http ones to prevent this kind of situation in the future.

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: Fix on Darwin
Date: Wed, 07 May 2025 21:23:12 +0000
Message-ID: <405052.rc2078515466@nixpkgs.nixlore.dev>
In-Reply-To: <405052.patch.d59541c99eae@nixpkgs.nixlore.dev>
References: <405052@nixpkgs.nixlore.dev> <405052.patch.d59541c99eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405052#discussion_r2078515466
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -49,8 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
>        circumvent this error.
>      */
>      ./patches/force-remove-codesign-then-add.patch
> +    ./patches/darwin-cs-preprocess.patch

For patches that are already merged upstream it is preferable to use `fetchpatch` instead of vendoring patches, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

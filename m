From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: fix desktop icon name
Date: Mon, 20 May 2024 08:36:20 +0000
Message-ID: <312920.rc1606445735@nixpkgs.nixlore.dev>
In-Reply-To: <312920.patch.d0b377f5ab88@nixpkgs.nixlore.dev>
References: <312920@nixpkgs.nixlore.dev> <312920.patch.d0b377f5ab88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312920#discussion_r1606445735
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>    sourceRoot = "frequest";
>  
> +  patches = [
> +    # TODO: Remove once a version is delivered with https://github.com/fabiobento512/FRequest/commit/22e98970b78f6d9ca0037c39c2492e93e836abff.
> +    ./0001-Change-desktop-icon-name.patch

Could you please `fetchpatch` it ? It would ensure that no one will forget to also remove the patch file itself from nixpkgs, and it would demand less space in nixpkgs clones.

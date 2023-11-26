From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid some list allocations in check-meta when checking licenses
Date: Sun, 26 Nov 2023 04:18:39 +0000
Message-ID: <269782.rc1405321886@nixpkgs.nixlore.dev>
In-Reply-To: <269782.rc1404866747@nixpkgs.nixlore.dev>
References: <269782@nixpkgs.nixlore.dev> <269782.rc1404866747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269782#discussion_r1405321886
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -34,23 +36,29 @@ let
>    hasLicense = attrs:
>      attrs ? meta.license;
>  
> -  hasAllowlistedLicense = assert areLicenseListsValid; attrs:
> -    hasLicense attrs && lib.lists.any (l: builtins.elem l allowlist) (lib.lists.toList attrs.meta.license);
> +  hasListedLicense = assert areLicenseListsValid; list: attrs:
> +    length list > 0 && hasLicense attrs && any (l: elem l list) (toList attrs.meta.license);

Done. Though it's worth noting that this branch is only hit when you have either allow/block listed licenses, so I'd wager the impact is tiny.

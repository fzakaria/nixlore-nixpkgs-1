From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid some list allocations in check-meta when checking licenses
Date: Sat, 25 Nov 2023 04:58:44 +0000
Message-ID: <269782.rc1404731888@nixpkgs.nixlore.dev>
In-Reply-To: <269782.rc1404725384@nixpkgs.nixlore.dev>
References: <269782@nixpkgs.nixlore.dev> <269782.rc1404725384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269782#discussion_r1404731888
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -34,23 +36,29 @@ let
> [...]
>  
>    allowUnsupportedSystem = config.allowUnsupportedSystem
>      || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
>  
> -  isUnfree = licenses: lib.lists.any (l: !l.free or true) licenses;
> +  isUnfree = licenses:
> +    if isAttrs licenses then !licenses.free or true
> +    # TODO: Returning false in the case of a string is a bug that should be fixed.

https://github.com/NixOS/nixpkgs/issues/269788

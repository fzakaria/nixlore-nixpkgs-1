From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Tue, 19 Mar 2024 16:42:10 +0000
Message-ID: <295946.rc1530736092@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1527186576@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1527186576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1530736092
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -2,14 +2,28 @@
> [...]
> +    concatMapStringsSep
> +    optionalString
> +    ;
> +
>    withPackages' = {
>      pkgs,
> -    ghc ? ghcWithPackages (p: with p; [ ieee754 ])
> +    ghc ? ghcWithPackages (p: [ p.ieee754 ])

Reverted.

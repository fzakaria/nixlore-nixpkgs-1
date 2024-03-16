From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:09:09 +0000
Message-ID: <295946.rc1527186576@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.9958010b0bea@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.9958010b0bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1527186576
X-GitHub-Login: fricklerhandwerk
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

I don't think that was wrong as it was. Just as with `rec`, `with` (or something *like* `with`) is not per se bad and *can* improve clarity under certain conditions - specifically when the surprising scoping behavior is actively avoided.

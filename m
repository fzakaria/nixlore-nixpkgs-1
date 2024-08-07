From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 15:10:26 +0000
Message-ID: <332983.rc1707223322@nixpkgs.nixlore.dev>
In-Reply-To: <332983.rc1707212738@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.rc1707212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707223322
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -193,8 +193,8 @@ stdenv.mkDerivation (finalAttrs: {
>          ];
>          part2 = builtins.attrNames wrapperDataSubstitutions;
>        };
> -    in lib.optionalString stdenv.isLinux
> -    ''
> +    in
> +    lib.optionalString stdenv.isLinux ''

> I'll squash once we have sorted out all issues.

I wouldn't want to squash all commits, as the diff noise is large for the `configureFlags` change... Perhaps if we'd fix `pmix` on Darwin the diff noise there will be negligible.

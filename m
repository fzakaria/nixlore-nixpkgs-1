From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 21 Apr 2024 06:58:06 +0000
Message-ID: <294504.rc1573643256@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573339414@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573339414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573643256
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>      "psycopg2"
>    ];
>  
> -  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.postgresql ];
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.libpq ];

> Alternatively just `libpq = postgresql_latest.override { systemdSupport = false; # ... and other unnecessary stuff for libpq }` and remove/rearrange the outputs a bit.

Hm, I don't think we need to build postgresql twice. I think this was discussed in one of the related issues already.

> I'd like `libpq` to just cross-compile and afaik stuff like systemd doesn't like to be cross-compiled. I'll test this as soon as I bootstrap the cross compiler.

Absolutely, my goal is to cross-compile, especially pkgsStatic, too. But I don't think we need a different build for the regular case for that - we just need the proper defaults, e.g. for systemd.

From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 18:22:14 +0000
Message-ID: <294504.rc1573363037@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573339414@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573339414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573363037
X-GitHub-Login: szlend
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

Alternatively just `libpq = postgresql_latest.override { systemdSupport = false;  # ... and other unnecessary stuff for libpq }` and remove/rearrange the outputs a bit.

I'd like `libpq` to just cross-compile and afaik stuff like systemd doesn't like to be cross-compiled. I'll test this as soon as I bootstrap the cross compiler.

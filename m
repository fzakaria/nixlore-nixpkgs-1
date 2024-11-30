From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sat, 30 Nov 2024 16:49:24 +0000
Message-ID: <345289.rc1864323284@nixpkgs.nixlore.dev>
In-Reply-To: <345289.rc1864313650@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.rc1864313650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1864323284
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -218,8 +218,7 @@ let
>        ++ lib.optionals pythonSupport [ "--with-python" ]
>        ++ lib.optionals jitSupport [ "--with-llvm" ]
>        ++ lib.optionals pamSupport [ "--with-pam" ]
> -      # This could be removed once the upstream issue is resolved:
> -      # https://postgr.es/m/flat/427c7c25-e8e1-4fc5-a1fb-01ceff185e5b%40technowledgy.de
> +      # This can be removed once v16 is removed. v17+ ships with it.
>        ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16") [ "LDFLAGS_EX_BE=-Wl,-export_dynamic" ]

Hmmm.. seems like the build for v17 fails on darwin with that, though. I'll need to double check whether it went in for v17 or only in the current v18 cycle.

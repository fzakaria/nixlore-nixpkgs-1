From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: some improvements to the derivation
Date: Thu, 26 Sep 2024 08:18:22 +0000
Message-ID: <344051.rc1776599540@nixpkgs.nixlore.dev>
In-Reply-To: <344051.patch.6178e9bd3c37@nixpkgs.nixlore.dev>
References: <344051@nixpkgs.nixlore.dev> <344051.patch.6178e9bd3c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344051#discussion_r1776599540
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -102,16 +98,17 @@ let
> [...]
>        ++ lib.optionals zstdEnabled [ zstd ]
> -      ++ lib.optionals systemdSupport' [ systemdLibs ]
> +      ++ lib.optionals systemdSupport [ systemdLibs ]
>        ++ lib.optionals pythonSupport [ python3 ]
>        ++ lib.optionals gssSupport [ libkrb5 ]
>        ++ lib.optionals stdenv'.hostPlatform.isLinux [ linux-pam ]
> -      ++ lib.optionals (!stdenv'.hostPlatform.isDarwin) [ libossp_uuid ];
> +      ++ lib.optionals (!stdenv'.hostPlatform.isDarwin) [ e2fsprogs ];

Can you explain why both `libossp_uuid` & `e2fsprogs` are needed? From what I've read in the commit message, only one of them is required?

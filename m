From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sun, 29 Sep 2024 18:15:33 +0000
Message-ID: <345289.rc1780101942@nixpkgs.nixlore.dev>
In-Reply-To: <345289.patch.a77adf3285ce@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.patch.a77adf3285ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1780101942
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -144,7 +144,7 @@ let
>        ++ lib.optionals gssSupport [ "--with-gssapi" ]
>        ++ lib.optionals pythonSupport [ "--with-python" ]
>        ++ lib.optionals jitSupport [ "--with-llvm" ]
> -      ++ lib.optionals stdenv'.hostPlatform.isLinux [ "--with-pam" ]
> +      ++ lib.optionals (stdenv'.hostPlatform.isLinux && !stdenv'.hostPlatform.isStatic) [ "--without-pam" ]

Hm, I am confused by the number of rebuilds... and this doesn't seem to be right. The "without" part is a left-over from testing. Let's see whether we still get rebuilds after fixing that.

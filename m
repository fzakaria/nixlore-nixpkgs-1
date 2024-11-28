From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Thu, 28 Nov 2024 19:56:40 +0000
Message-ID: <345289.rc1862643333@nixpkgs.nixlore.dev>
In-Reply-To: <345289.rc1780169824@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.rc1780169824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1862643333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -147,7 +151,11 @@ let
> [...]
>        ++ lib.optionals pythonSupport [ "--with-python" ]
>        ++ lib.optionals jitSupport [ "--with-llvm" ]
> -      ++ lib.optionals stdenv'.hostPlatform.isLinux [ "--with-pam" ]
> +      # Building with linux-pam in pkgsStatic gives a few "undefined reference" errors like this:
> +      #   /nix/store/3s55icpsbc36sgn7sa8q3qq4z6al6rlr-linux-pam-static-x86_64-unknown-linux-musl-1.6.1/lib/libpam.a(pam_audit.o):
> +      #     in function `pam_modutil_audit_write':(.text+0x571):
> +      #     undefined reference to `audit_close'
> +      ++ lib.optionals (stdenv'.hostPlatform.isLinux && !stdenv'.hostPlatform.isStatic) [ "--with-pam" ]

A new version of linux-pam was released, which only supports meson. I wasn't able to make that work, yet, so couldn't try whether that would improve this static build. Something for another day.

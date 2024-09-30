From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Mon, 30 Sep 2024 06:20:59 +0000
Message-ID: <345289.rc1780499391@nixpkgs.nixlore.dev>
In-Reply-To: <345289.rc1780169824@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.rc1780169824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1780499391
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

I'll have a look, but I'm not sure how useful that would be. I just looked and `pkgsStatic.linux-pam` contains *only* static libraries. But AFAICT, PAM is built around the idea of loading those authentication modules as shared libraries at run-time, depending on config. You'd probably have to link whatever authentication module you're going to use statically into the binary as well, but I'm not sure whether PAM would actually make use of that and how you'd configure it in that case.

Maybe it's a "linux-pam inherently doesn't make sense in pkgsStatic" as you earlier asked for, despite it being built fine on it's own.

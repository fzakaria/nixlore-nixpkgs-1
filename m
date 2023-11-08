From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 05:23:58 +0000
Message-ID: <265935.rc1386005763@nixpkgs.nixlore.dev>
In-Reply-To: <265935.r1719387776@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.r1719387776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386005763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
> @@ -34,9 +34,6 @@ let
>                else            /* "4.8" */   isl_0_14;
>        } // lib.optionalAttrs (majorMinorVersion == "4.8") {
>          texinfo = texinfo5; # doesn't validate since 6.1 -> 6.3 bump
> -      } // lib.optionalAttrs (majorMinorVersion == "4.9") {
> -        # Build fails on Darwin with clang
> -        stdenv = if stdenv.isDarwin then gccStdenv else stdenv;

Please move this to another PR; it's an easy approval.  Also, that way it can go directly to `master`.

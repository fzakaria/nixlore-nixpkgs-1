From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 20:01:07 +0000
Message-ID: <370949.rc1903146591@nixpkgs.nixlore.dev>
In-Reply-To: <370949.rc1903144521@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.rc1903144521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903146591
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -53,6 +54,10 @@ assert withNetworking -> curl != null && openssl != null;
>  assert withFFI -> libffi != null;
>  assert withMisc -> libeb != null;
>  
> +let
> +  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;

This was caused by the gcc update, so only gcc stdenvs should be modified. This changes nothing for clang stdenvs and it shouldn't have broken by the recent gcc14 bump.

We wouldn't want to force stdenvs that are clang by default to gcc, so this is the way.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 19:42:24 +0000
Message-ID: <370949.rc1903144476@nixpkgs.nixlore.dev>
In-Reply-To: <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903144476
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -53,6 +54,10 @@ assert withNetworking -> curl != null && openssl != null;
> [...]
>  assert withMisc -> libeb != null;
>  
> +let
> +  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;
> +in
> +
>  stdenv.mkDerivation rec {
>    version = "1.8.8";

Pushed a commit that updates the package, but doesn't help with the VA_COPY issue.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 21:55:57 +0000
Message-ID: <370949.rc1903158591@nixpkgs.nixlore.dev>
In-Reply-To: <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903158591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -53,16 +53,20 @@ assert withNetworking -> curl != null && openssl != null;
>  assert withFFI -> libffi != null;
>  assert withMisc -> libeb != null;
>  
> +let
> +  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;

You can apply https://github.com/uim/uim/commit/99fd890fa601b81ff99e5e0f1977fe309f56b90e instead.

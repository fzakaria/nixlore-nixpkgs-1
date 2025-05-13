From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: set cflags
Date: Tue, 13 May 2025 15:20:08 +0000
Message-ID: <389287.rc2087088639@nixpkgs.nixlore.dev>
In-Reply-To: <389287.rc2060776217@nixpkgs.nixlore.dev>
References: <389287@nixpkgs.nixlore.dev> <389287.rc2060776217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389287#discussion_r2087088639
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
>      gawk
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-DZAPRET_GH_VER=${finalAttrs.src.tag} -DZAPRET_GH_HASH=0000000";

`NIX_CFLAGS_COMPILE` adds these flags to each `cc` invocation via nixpkgs wrapper so it's a bit of a blunt tool. If the build system has the ability to set them then it's better to utilize it since it may preprocess or ignore them for some invocations. In this project it's possible to set them via `env.CFLAGS` if you prefer the `env` approach.

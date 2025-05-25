From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatprove: fix building with gcc 14
Date: Sun, 25 May 2025 20:17:24 +0000
Message-ID: <407720.rc2106296926@nixpkgs.nixlore.dev>
In-Reply-To: <407720.rc2094074870@nixpkgs.nixlore.dev>
References: <407720@nixpkgs.nixlore.dev> <407720.rc2094074870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407720#discussion_r2106296926
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -121,8 +121,8 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      # gnat2why/gnat_src points to the GNAT sources
> -    tar xf ${gnat.cc.src} gcc-${gnat.cc.version}/gcc/ada
> -    mv gcc-${gnat.cc.version}/gcc/ada gnat2why/gnat_src
> +    tar xf ${gnat.cc.src} --wildcards gcc-*/gcc/ada

Done

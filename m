From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.10.8 -> 1.12.0
Date: Mon, 26 Feb 2024 13:51:43 +0000
Message-ID: <291173.rc1502648655@nixpkgs.nixlore.dev>
In-Reply-To: <291173.patch.202dd43c67a8@nixpkgs.nixlore.dev>
References: <291173@nixpkgs.nixlore.dev> <291173.patch.202dd43c67a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291173#discussion_r1502648655
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
> @@ -61,18 +57,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ pkg-config meson ninja ];
> +  nativeBuildInputs = [ pkg-config meson ninja python3 glibcLocales ];
>  
>    doCheck = true;
>  
> +  # Tests need a UTF-8 aware locale configured
> +  LANG = "C.UTF-8";

Should be `env.LANG`

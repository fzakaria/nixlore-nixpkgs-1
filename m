From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: bugfix for macOS
Date: Mon, 06 Nov 2023 13:19:05 +0000
Message-ID: <265718.rc1383319592@nixpkgs.nixlore.dev>
In-Reply-To: <265718.rc1383234470@nixpkgs.nixlore.dev>
References: <265718@nixpkgs.nixlore.dev> <265718.rc1383234470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265718#discussion_r1383319592
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
> @@ -30,46 +30,48 @@ stdenv.mkDerivation {
> [...]
>  
>    buildCommand = ''
>      for i in $exes; do
>        cabextract --lowercase $i
>      done
>      cabextract --lowercase viewer1.cab
> +    # Avoid issues with case-insensitive file systems
> +    rename 's/\.ttf$/.tt/' *.ttf

Many thanks for the feedback! Have adopted your suggestion except have used `.tmp` instead of `.temp`.

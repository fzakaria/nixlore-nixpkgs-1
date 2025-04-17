From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geocode-glib: drop, geocode-glib_2: refactor
Date: Thu, 17 Apr 2025 16:03:05 +0000
Message-ID: <399091.rc2049258408@nixpkgs.nixlore.dev>
In-Reply-To: <399091.rc2049206076@nixpkgs.nixlore.dev>
References: <399091@nixpkgs.nixlore.dev> <399091.rc2049206076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399091#discussion_r2049258408
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geocode-glib_2/package.nix b/pkgs/by-name/ge/geocode-glib_2/package.nix
> @@ -53,28 +53,30 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dsoup2=false"
>      "-Dinstalled_test_prefix=${placeholder "installedTests"}"
>    ];
>  
>    passthru = {
>      updateScript = gnome.updateScript {
> -      packageName = pname;
> +      packageName = finalAttrs.pname;

removing `with lib` is fair - the pname thing was discouraged in fetchers due to unexpected behavior with overrides, but passthru things are not executed with overrides, so is that argument even valid here?

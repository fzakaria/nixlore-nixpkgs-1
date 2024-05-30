From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add darwin support
Date: Thu, 30 May 2024 08:30:56 +0000
Message-ID: <313797.rc1620252330@nixpkgs.nixlore.dev>
In-Reply-To: <313797.rc1612588714@nixpkgs.nixlore.dev>
References: <313797@nixpkgs.nixlore.dev> <313797.rc1612588714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313797#discussion_r1620252330
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -126,63 +144,81 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook preInstall
> -
> -    mkdir -p $out/opt/Vesktop
> -    cp -r dist/linux-*unpacked/resources $out/opt/Vesktop/
> -
> +  postBuild = lib.optionalString stdenv.isLinux ''
>      pushd build
>      ${libicns}/bin/icns2png -x icon.icns

i would consider generating the icons to be building. i also just think it looks a bit cleaner

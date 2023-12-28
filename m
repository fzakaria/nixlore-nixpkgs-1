From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Thu, 28 Dec 2023 19:49:47 +0000
Message-ID: <277128.rc1437855310@nixpkgs.nixlore.dev>
In-Reply-To: <277128.rc1437827910@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev> <277128.rc1437827910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#discussion_r1437855310
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -83,9 +84,13 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      # Would require qt otherwise.
> -    "-DBUILD_DEMO_VIEWER=OFF"
> +    "-DBUILD_DEMO_VIEWER:BOOL=OFF"
> +    "-DFONTS_INSTALL_DIR:PATH=lib/mapnik/fonts"
> +    "-DPLUGINS_INSTALL_DIR:PATH=lib/mapnik/input"

I added a patch to address this behavior.

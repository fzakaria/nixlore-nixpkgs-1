From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Fri, 04 Oct 2024 11:33:47 +0000
Message-ID: <340077.rc1787582697@nixpkgs.nixlore.dev>
In-Reply-To: <340077.rc1784575484@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.rc1784575484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1787582697
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
>      ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
>  
> -  dontDisableStatic = if withStatic then 1 else 0;
> +  dontDisableStatic = withStatic;

This parameter defines which files will be removed  in `postInstall`.

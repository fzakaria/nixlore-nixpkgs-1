From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: fix build
Date: Fri, 18 Oct 2024 11:34:27 +0000
Message-ID: <349516.rc1806350847@nixpkgs.nixlore.dev>
In-Reply-To: <349516.patch.3f69f471b951@nixpkgs.nixlore.dev>
References: <349516@nixpkgs.nixlore.dev> <349516.patch.3f69f471b951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349516#discussion_r1806350847
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -86,7 +87,13 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  patches = [ ./shutup-erofs-errors.patch ];
> +  patches = [
> +    ./shutup-erofs-errors.patch
> +    (fetchpatch {
> +      url = "https://github.com/renpy/renpy/pull/5687.patch?full_index=1";

This is not reproducible. Please add patch file to nixpkgs.

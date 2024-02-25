From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rPackages.hdf5r: fix compile error
Date: Sun, 25 Feb 2024 12:55:44 +0000
Message-ID: <291004.rc1501815726@nixpkgs.nixlore.dev>
In-Reply-To: <291004.rc1501813171@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev> <291004.rc1501813171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004#discussion_r1501815726
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -472,7 +472,10 @@ let
>      VariantAnnotation = with pkgs; [ zlib.dev curl.dev ];
>      snpStats = [ pkgs.zlib.dev ];
>      vcfppR = [ pkgs.curl.dev pkgs.bzip2 pkgs.zlib.dev pkgs.xz];
> -    hdf5r = [ pkgs.hdf5.dev ];
> +    hdf5r = [ (pkgs.hdf5_1_10.dev.overrideAttrs (prev: new: {

Yes, I'm not sure where it belongs. Just keep in mind that it's not an rPackage itself that's overridden, but one of it's nativeBuildInputs.

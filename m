From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:47:05 +0000
Message-ID: <299250.rc1541269396@nixpkgs.nixlore.dev>
In-Reply-To: <299250.patch.0ed302919ae7@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.patch.0ed302919ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1541269396
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
>  
>    # rpm/rpmlib.h includes popt.h, and then the pkg-config file mentions these as linkage requirements
>    propagatedBuildInputs = [ popt nss db bzip2 libarchive libbfd ]
> -    ++ lib.optional stdenv.isLinux elfutils;
> +    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform elfutils) elfutils;

Does not cause a rebuild

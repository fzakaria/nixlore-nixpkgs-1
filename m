From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Fri, 21 Jun 2024 21:11:27 +0000
Message-ID: <318620.rc1649433051@nixpkgs.nixlore.dev>
In-Reply-To: <318620.rc1649270210@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.rc1649270210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649433051
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,32 +1,17 @@
> [...]
> -, gcc, python3Packages, perl, perlPackages, makeWrapper, fetchpatch
> -}:
> +, gcc, python3Packages, perl, perlPackages, makeWrapper, }:
>  
>  stdenv.mkDerivation rec {
>    pname = "john";
> -  version = "1.9.0-jumbo-1";
> +  version = "rolling-2404";

that doesn't work, because the tag is in a seperate repo, upstream is a bit messy there..

they've tagged that version in their "john-packages" repo, which contains some binary builds and instructions for packaging and stuff, but it's not tagged in the actual "john" repo containing the code of the project, which is the one we fetch

that's why I've just used the same commit hash that's referenced in their package repo

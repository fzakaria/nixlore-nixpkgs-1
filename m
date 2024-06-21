From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Fri, 21 Jun 2024 21:32:52 +0000
Message-ID: <318620.rc1649447194@nixpkgs.nixlore.dev>
In-Reply-To: <318620.rc1649270210@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.rc1649270210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649447194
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

to make this a bit clearer

the upstream organization has two repos

john
john-packages

john has the actual code and some old version tags, john-packages has some scripts for packaging 

on john-packages, there is an official version tag for rolling-2404, with packaging instructions that refer back to the john repo at a specific commit hash

that is why i used the version name from john-packages and directly fetch the corresponding code from john

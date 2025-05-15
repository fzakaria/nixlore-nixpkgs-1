From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pycxx: fix postInstall
Date: Thu, 15 May 2025 13:54:20 +0000
Message-ID: <406664.rc2091234178@nixpkgs.nixlore.dev>
In-Reply-To: <406664.patch.e299db3d3bd5@nixpkgs.nixlore.dev>
References: <406664@nixpkgs.nixlore.dev> <406664.patch.e299db3d3bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406664#discussion_r2091234178
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>  
>    postInstall = ''
>      mkdir -p $dev/include
> -    mv $out/include/${python.libPrefix}*/CXX/ $dev/include/CXX/
> +    mv $out/include/${python.libPrefix}*/cxx/ $dev/include/CXX/

Shouldn't this have also lower-cased the destination directory? As `$dev/include/cxx`

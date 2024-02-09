From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support xvidcore
Date: Fri, 09 Feb 2024 22:56:17 +0000
Message-ID: <287540.rc1484875390@nixpkgs.nixlore.dev>
In-Reply-To: <287540.rc1484793413@nixpkgs.nixlore.dev>
References: <287540@nixpkgs.nixlore.dev> <287540.rc1484793413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287540#discussion_r1484875390
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xvidcore/default.nix b/pkgs/development/libraries/xvidcore/default.nix
> @@ -35,12 +35,17 @@ stdenv.mkDerivation rec {
>      rm $out/lib/*.a
>    '';
>  
> +  # Dependants of xvidcore don't know to look in bin for dependecies. Link them
> +  # in lib so other depedants of xvidcore can find the dlls.

 > I think the hook can be improved. When creating my own windows application, I need to manually copy dlls to bin which is not ideal. See [seanybaggins/qt-package-overalys@`bcd044b`/nix/overlays/pkgs/qtapp-example/default.nix#L36-L43](https://github.com/seanybaggins/qt-package-overalys/blob/bcd044bdba9be492e4694d096edb0bb4e9dbb027/nix/overlays/pkgs/qtapp-example/default.nix#L36-L43)
 
 The `/bin` copies/links should be done by the hook as long as you add the packages to `buildInputs`.

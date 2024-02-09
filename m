From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support xvidcore
Date: Fri, 09 Feb 2024 20:53:59 +0000
Message-ID: <287540.rc1484793413@nixpkgs.nixlore.dev>
In-Reply-To: <287540.patch.fac87f69c207@nixpkgs.nixlore.dev>
References: <287540@nixpkgs.nixlore.dev> <287540.patch.fac87f69c207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287540#discussion_r1484793413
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

Please give an example

Can the hook be improved https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/win-dll-link.sh

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Wed, 06 Mar 2024 01:46:02 +0000
Message-ID: <290409.rc1513706704@nixpkgs.nixlore.dev>
In-Reply-To: <290409.rc1511992420@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev> <290409.rc1511992420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#discussion_r1513706704
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -5,31 +5,40 @@
> [...]
> -  nativeBuildInputs = [ cmake pkgconf ];
> +  nativeBuildInputs = [ cmake pkgconf makeWrapper ];
>    buildInputs = [ freetype expat ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/onagre \
> +      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath [ libX11 libXcursor libXi libXrandr ]} \
> +      --prefix PATH : ${pop-launcher}/bin

Therefore it deserves a fixup on pop-launcher!

But let's ignore this for now.

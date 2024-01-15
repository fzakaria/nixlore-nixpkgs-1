From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Mon, 15 Jan 2024 15:34:27 +0000
Message-ID: <265545.rc1452519398@nixpkgs.nixlore.dev>
In-Reply-To: <265545.rc1451833476@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev> <265545.rc1451833476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#discussion_r1452519398
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
> @@ -57,7 +57,11 @@ stdenv.mkDerivation rec {
>  
>    buildCommand = let
>      wrapWith = makeWrapper: filename:
> -      "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
> +      ''
> +        ${makeWrapper} ${filename} \
> +          --set ADM_ROOT_DIR $out \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") ]}

@a-n-n-a-l-e-e I'm not sure I understood what your suggestion tries to fix - I tested the package now and it builds and runs fine for me, also the Nix code is clean IMO. The only issue is that the binaries are wrapped twice, as mentioned in my other comment.

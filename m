From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Mon, 15 Jan 2024 16:52:45 +0000
Message-ID: <265545.rc1452597102@nixpkgs.nixlore.dev>
In-Reply-To: <265545.rc1451833476@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev> <265545.rc1451833476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#discussion_r1452597102
X-GitHub-Login: ghost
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

sure, though, i've never run the program before -- i just recognized the issue.
https://github.com/NixOS/nixpkgs/pull/281173

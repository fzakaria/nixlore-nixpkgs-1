From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Sun, 15 Sep 2024 09:44:37 +0000
Message-ID: <301440.rc1760008555@nixpkgs.nixlore.dev>
In-Reply-To: <301440.rc1760007214@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev> <301440.rc1760007214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#discussion_r1760008555
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -9,16 +9,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      install -Dm644 *.otf -t $out/share/fonts/opentype
>      install -Dm644 *.bdf -t $out/share/fonts/misc
>      install -Dm644 *.otb -t $out/share/fonts/misc
> +    install -Dm644 *.fnt -t $out/share/fonts/misc
>      install -Dm644 *.woff -t $out/share/fonts/woff
>      install -Dm644 *.woff2 -t $out/share/fonts/woff2
>  
> +    for f in *.fnt; do fnt2psf $f $(basename -- $f .fnt).psf; done

This PR based on

>version = "1.23.2";

https://github.com/slavfox/Cozette/compare/v.1.23.1...v.1.25.1#diff-a6beacdf6c5c51a65cb4a7adf013275c2e2f74cc9b4235e0c66dc6026a45f84c

https://github.com/NixOS/nixpkgs/pull/332970

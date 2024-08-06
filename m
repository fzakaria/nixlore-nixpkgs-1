From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Tue, 06 Aug 2024 04:27:48 +0000
Message-ID: <301440.rc1704892136@nixpkgs.nixlore.dev>
In-Reply-To: <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev> <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#discussion_r1704892136
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -9,16 +9,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      install -Dm644 *.bdf -t $out/share/fonts/misc
>      install -Dm644 *.otb -t $out/share/fonts/misc
> +    install -Dm644 *.fnt -t $out/share/fonts/misc
>      install -Dm644 *.woff -t $out/share/fonts/woff
>      install -Dm644 *.woff2 -t $out/share/fonts/woff2
>  
> +    for f in *.fnt; do fnt2psf $f $(basename -- $f .fnt).psf; done
> +    install -Dm644 *.psf -t $out/share/fonts/misc

How about using consolefonts for psf path as other packages?

```suggestion
    install -Dm644 *.psf -t $out/share/consolefonts
```

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaybg: wrap for webp support
Date: Sun, 23 Jun 2024 23:23:51 +0000
Message-ID: <322045.rc1650206155@nixpkgs.nixlore.dev>
In-Reply-To: <322045.patch.548c2a44797d@nixpkgs.nixlore.dev>
References: <322045@nixpkgs.nixlore.dev> <322045.patch.548c2a44797d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322045#discussion_r1650206155
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
> @@ -17,13 +19,29 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ wayland wayland-protocols cairo gdk-pixbuf ];
>  
>    mesonFlags = [
>      "-Dgdk-pixbuf=enabled" "-Dman-pages=enabled"
>    ];
>  
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")

I don't see `makeWrapper` getting called anywhere?

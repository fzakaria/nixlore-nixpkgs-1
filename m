From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: add 3D rendering support
Date: Tue, 15 Apr 2025 06:09:10 +0000
Message-ID: <398482.rc2043700682@nixpkgs.nixlore.dev>
In-Reply-To: <398482.patch.16abe4ceb388@nixpkgs.nixlore.dev>
References: <398482@nixpkgs.nixlore.dev> <398482.patch.16abe4ceb388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398482#discussion_r2043700682
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -63,10 +75,13 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/{bin,opt/Weasis/share/{applications,pixmaps}}
> +
> +    mv weasis-${platform}-jdk${lib.versions.major jre.version}-${version}/Weasis/* $out/opt/Weasis
> +    mv $out/opt/Weasis/lib/*.png $out/opt/Weasis/share/pixmaps/
>  
> -    mv weasis-${platform}-jdk${lib.versions.major jre.version}-${version}/Weasis/* $out/
> -    mv $out/lib/*.png $out/share/pixmaps/
> +    makeWrapper $out/opt/Weasis/bin/Weasis $out/bin/Weasis \

There's another executable in `$out/opt/Weasis/bin/`. You mind going through all of them. Something like this:
```suggestion
    for bin in $out/opt/Weasis/bin/*; do
      makeWrapper $bin $out/bin/$(basename $bin) \
```

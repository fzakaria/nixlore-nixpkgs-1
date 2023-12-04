From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Mon, 04 Dec 2023 07:26:31 +0000
Message-ID: <271923.rc1413461264@nixpkgs.nixlore.dev>
In-Reply-To: <271923@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1413461264
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -252,14 +252,29 @@ backendStdenv.mkDerivation rec {
> [...]
> +    ''
> +      for qtdir in imageformats platforms tls wayland-graphics-integration-client xcbglintegrations; do
> +        for qtlib in $out/host-linux-x64/Plugins/$qtdir/libq*.so; do
> +          filename=$(basename $qtlib)
> +            for qtpkgdir in ${lib.concatMapStringsSep " " (x: qt6Packages.${x}) ["qtbase" "qtimageformats" "qtsvg" "qtwayland"]}; do
> +            if [ -e $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename ]; then
> +              ln -snf $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename $qtlib
> +            fi

```suggestion
          for qtpkgdir in ${lib.concatMapStringsSep " " (x: qt6Packages.${x}) ["qtbase" "qtimageformats" "qtsvg" "qtwayland"]}; do
          if [ -e $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename ]; then
            ln -snf $qtpkgdir/lib/qt-6/plugins/$qtdir/$filename $qtlib
          fi
```
indentation seems off relative to the rest of the code

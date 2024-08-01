From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 20:07:55 +0000
Message-ID: <331491.rc1700782171@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700782171
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      done
> +
> +      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/
> +
> +      mkdir -p $out/bin
> +      ln -s $out/libexec/material-maker $out/bin/material-maker
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''

```suggestion
  stdenvNoCC,
  fetchzip,

  # build deps
  autoPatchelfHook,
  copyDesktopItems,
  makeDesktopItem,

  # runtime deps
  libGL,
  libGLU,
  libX11,
  libXcursor,
  libXext,
  libXfixes,
  libXi,
  libXinerama,
  libXrandr,
  libXrender,
}:
let
  pname = "material-maker";
  version = "1.3";
  versionUnderscore = "${lib.replaceStrings [ "." ] [ "_" ] version}";

  sources = {
    linux = fetchzip {
      url = "https://github.com/RodZill4/${pname}/releases/download/${version}/material_maker_${versionUnderscore}_linux.tar.gz";
      hash = "sha256-WEu5gVfnswB5zYzu3leOL+hKOBzJbn48gHQKshlfOh4=";
    };
    darwin = fetchzip {
      url = "https://github.com/RodZill4/${pname}/releases/download/${version}/material_maker_${versionUnderscore}.dmg";
      hash = "07isbwcv42klh0y7wvn93hw4ms1girbxxvlcrmwh1cz7ay0vjjsq";
    };
  };
in
stdenvNoCC.mkDerivation (finalAttrs: {
  inherit pname version;

  src =
    if stdenvNoCC.isLinux && stdenvNoCC.isx86_64 then
      sources.linux
    else if stdenvNoCC.isDarwin then
      sources.darwin
    else
      throw "unsupported platform";

  nativeBuildInputs = [
    autoPatchelfHook
    copyDesktopItems
  ];

  buildInputs = [
    libGL
    libGLU
    libX11
    libXcursor
    libXext
    libXfixes
    libXi
    libXinerama
    libXrandr
    libXrender
  ];

  desktopItems = makeDesktopItem {
    name = "material-maker";
    exec = "material-maker";
    icon = "material-maker";
    genericName = "Procedural texture generation and 3D model painting tool";
    desktopName = "Material Maker";
    comment = finalAttrs.meta.description;
    terminal = false;
    categories = [
      "Graphics"
      "3DGraphics"
    ];
    keywords = [ "material" ];
  };

  installPhase =
    ''
      runHook preInstall
    ''
    + lib.optionalString stdenvNoCC.isLinux ''
      install -D -m 755 $src/material_maker.x86_64 $out/libexec/material-maker
      install -D -m 644 $src/material_maker.pck $out/libexec/material-maker.pck

      for dir in examples library nodes doc environments meshes export; do
        cp -R $src/$dir $out/libexec
      done

      install -D -m 644 $src/doc/_static/icon.png -t $out/share/icons/hicolor/256x256/apps/

      mkdir -p $out/bin
      ln -s $out/libexec/material-maker $out/bin/material-maker
    ''
    + lib.optionalString stdenvNoCC.isDarwin ''
```

Since no C compiler is needed

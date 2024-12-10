From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cubyz
Date: Tue, 10 Dec 2024 12:21:59 +0000
Message-ID: <363653.c2531489322@nixpkgs.nixlore.dev>
In-Reply-To: <363653@nixpkgs.nixlore.dev>
References: <363653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363653#issuecomment-2531489322
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I think is not good to go in PR but if that can help anyone on this package.

```
{
  lib,
  pkgs,
  stdenv,
  writeScript,
  buildFHSUserEnv,
  makeWrapper,
  fetchFromGitHub,
  fetchurl,
  pkg-config,
  libGL,
  alsa-lib,
  xorg,
}:

let
  zigVersion = "0.14.0-dev.1550+4fba7336a";

  zigBuild = fetchurl {
    url = "https://github.com/PixelGuys/Cubyz-zig-versions/releases/download/${zigVersion}/zig-linux-x86_64-${zigVersion}.tar.xz";
    sha256 = "sha256-ojZI7jtDbhYxxg8RoHJ23RcXo5Vyq0bIJlGHmGha4Tg=";
  };

  src = fetchFromGitHub {
    owner = "PixelGuys";
    repo = "Cubyz";
    rev = "0f754c44a001958c26c0f32017e8a0a166e57620";
    sha256 = "sha256-ULkzdnRJ5rA+/zyXeT6W2a/vcJtFtGtyRteDxzYmHWM=";
  };

  buildInputs = [
    libGL
    alsa-lib
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXext
    xorg.libXi
  ];

in
buildFHSUserEnv {
  name = "cubyz";

  targetPkgs =
    pkgs:
    (with pkgs; [
      libGL
      alsa-lib
      xorg.libX11
      xorg.libXcursor
      xorg.libXrandr
      xorg.libXinerama
      xorg.libXext
      xorg.libXi
      pkg-config
      makeWrapper
    ]);

  profile = ''
    export LD_LIBRARY_PATH="${lib.makeLibraryPath buildInputs}"
    export PKG_CONFIG_PATH="${lib.makeSearchPath "lib/pkgconfig" buildInputs}"
    export LIBRARY_PATH="${lib.makeLibraryPath buildInputs}"
  '';

  runScript = writeScript "cubyz-build" ''
    #!${stdenv.shell}
    set -e

    BUILDDIR=$(mktemp -d)
    trap 'rm -rf "$BUILDDIR"' EXIT

    echo "Copying sources..."
    cp -r ${src}/* "$BUILDDIR/"
    cd "$BUILDDIR"
    chmod -R +w .

    echo "Setting up Zig..."
    mkdir -p compiler/zig
    mkdir -p ~/.cache/zig
    tar xf ${zigBuild} -C compiler/zig --strip-components=1
    chmod +x compiler/zig/zig

    echo "Building Cubyz..."
    export ZIG_GLOBAL_CACHE_DIR="$HOME/.cache/zig"
    export ZIG_LOCAL_CACHE_DIR="$BUILDDIR/.zig-cache"

    ./compiler/zig/zig build --verbose

    echo "Installing..."
    mkdir -p $out/{bin,share/cubyz}
    install -Dm755 zig-out/bin/Cubyzig $out/bin/cubyz

    if [ -d "assets" ]; then
      cp -r assets $out/share/cubyz/
    fi
  '';

  meta = with lib; {
    description = "A 3D voxel sandbox game written in Zig";
    homepage = "https://github.com/PixelGuys/Cubyz";
    license = licenses.mit;
    platforms = platforms.linux;
    maintainers = with maintainers; [ liberodark ];
    mainProgram = "cubyz";
  };
}
```

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: extempore
Date: Sun, 26 Jan 2025 22:43:42 +0000
Message-ID: <373971.c2614620398@nixpkgs.nixlore.dev>
In-Reply-To: <373971@nixpkgs.nixlore.dev>
References: <373971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373971#issuecomment-2614620398
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a nix package **using upstream pre-built binary**.

```nix
# extempore-bin.nix
{
  alsa-lib,
  autoPatchelfHook,
  fetchurl,
  lib,
  libGL,
  stdenv,
  unzip,
  xorg,
  zlib,
  makeBinaryWrapper,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "extempore-bin";
  version = "0.8.9";

  src = fetchurl {
    url = "https://github.com/digego/extempore/releases/download/v${finalAttrs.version}/extempore-v${finalAttrs.version}-ubuntu-20.04.zip";
    hash = "sha256-O2ZVaICFyV4zZQBufmuGMIiluqvvr8OP2v9amSuQj4g=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeBinaryWrapper
    unzip
  ];

  buildInputs = [
    alsa-lib
    libGL
    stdenv.cc.cc
    xorg.libX11
    xorg.libXcursor
    xorg.libXinerama
    xorg.libXrandr
    xorg.libXxf86vm
    zlib
  ];

  preInstall = ''
    mkdir -p $out/{bin,opt}
    cp -r * $out/opt
    mv $out/opt/extempore $out/bin/
    wrapProgram $out/bin/extempore --add-flags "--sharedir $out/opt"
  '';

  meta = {
    description = "Cyber-physical programming environment";
    homepage = "https://extemporelang.github.io";
    license = lib.licenses.bsd2;
    mainProgram = "extempore";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };
})
```

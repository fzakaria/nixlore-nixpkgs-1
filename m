From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.pedalboard
Date: Wed, 20 Nov 2024 19:12:56 +0000
Message-ID: <351988.c2489356309@nixpkgs.nixlore.dev>
In-Reply-To: <351988@nixpkgs.nixlore.dev>
References: <351988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351988#issuecomment-2489356309
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error(should be fixable by a simple patch):
```
juce_DropShadower.cpp:162:47: error: ‘exchange’ is not a member of ‘std’
```
Derivation:
```nix
{
  pkgs,
  lib,
  python3,
  fetchgit,
  fetchFromGitHub,
  juce,
  stdenv,
  libcxx,
  darwin,
  pcre,
}:

python3.pkgs.buildPythonPackage rec {
  pname = "pedalboard";
  version = "0.8.3";
  pyproject = true;

  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
    "-I${lib.getDev libcxx}/include/c++/v1"
    "-I${pkgs.juce}/share/juce/modules"
    "-I${pkgs.juce}/share/juce/modules/juce_audio_processors/format_types/VST3_SDK"
  ];

  src = fetchgit {
    url = "https://github.com/spotify/pedalboard.git";
    rev = "v${version}";
    hash = "sha256-kp2PJ3dadfbsxtAogYnwc0dzfEbmET/tIUP0M9B0Udg=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = with python3.pkgs; [
    pkgs.pkg-config-unwrapped
    pkgs.python3Packages.pkgconfig
    setuptools
    wheel
    pybind11
    juce
    pcre

    pkgs.gnumake
    pkgs.xorg.libX11.dev
    pkgs.xorg.libXft
    pkgs.xorg.libXinerama
    pkgs.xorg.xrandr
    pkgs.xorg.libXrandr
    pkgs.xorg.libxshmfence
    pkgs.xorg.libXext
    pkgs.xorg.xcursorgen
    pkgs.xorg.libXcursor

    (pkgs.python3Packages.freetype-py.overridePythonAttrs (old: {
      propagatedBuildInputs = old.propagatedBuildInputs ++ [
        pkgs.pkg-config-unwrapped
        pkgs.freetype
        pkgs.libsForQt5.libopenshot-audio
        pkgs.juce

        pkgs.gnumake
        pkgs.xorg.libX11.dev
        pkgs.xorg.libXft
        pkgs.xorg.libXinerama
        pkgs.xorg.xrandr
        pkgs.xorg.libXrandr
        pkgs.xorg.libxshmfence
        pkgs.xorg.libXext
        pkgs.xorg.xcursorgen
        pkgs.xorg.libXcursor

      ];
    }))

  ];

  propagatedBuildInputs =
    with python3.pkgs;
    [
      pkgs.pkg-config-unwrapped
      pkgs.python3Packages.pkgconfig
      numpy
      setuptools
      wheel
      pybind11
      juce

      pkgs.freetype
      pkgs.juce
      pkgs.libsForQt5.libopenshot-audio

      pkgs.gnumake
      pkgs.xorg.libX11.dev
      pkgs.xorg.libXft
      pkgs.xorg.libXinerama
      pkgs.xorg.xrandr
      pkgs.xorg.libXrandr
      pkgs.xorg.libxshmfence
      pkgs.xorg.libXext
      pkgs.xorg.xcursorgen
      pkgs.xorg.libXcursor

    ]
    ++ lib.optionals stdenv.isDarwin (
      with darwin.apple_sdk.frameworks;
      [
        Accelerate
        AudioToolbox
        AudioUnit
        Carbon
        Cocoa
        CoreAudio
        CoreAudioKit
        CoreServices
        DiscRecording
        MetalKit
        WebKit
      ]
    );

  pythonImportsCheck = [ "pedalboard" ];

  meta = with lib; {
    description = "A Python library for working with audio";
    homepage = "https://github.com/spotify/pedalboard";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ carlthome ];
    mainProgram = "pedalboard";
  };
}
```

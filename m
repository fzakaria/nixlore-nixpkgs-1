From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_HyperHDR_20.0.0.0_=E2=86=92_21.0.0.0?=
Date: Mon, 10 Mar 2025 09:05:16 +0000
Message-ID: <388630.c2709874243@nixpkgs.nixlore.dev>
In-Reply-To: <388630@nixpkgs.nixlore.dev>
References: <388630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388630#issuecomment-2709874243
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update it myself but couldn't manage to deal with this error:
```
-- Installing: /nix/store/9zvws8xbvx3f0i4v7pd6hn6f9kns6g41-hyperhdr-v21.0.0.0/bin/hyperhdr
CMake Error at sources/hyperhdr/cmake_install.cmake:226 (file):
  file Multiple conflicting paths found for libsystemd.so.0:

    /nix/store/7p0ma0wx3l9ffxdh1zbfn90n2dxazyiq-systemd-minimal-256.10/lib/libsystemd.so.0
    /nix/store/qzpdmv5hnf52ln42hkbc874q37rrmbyy-systemd-minimal-libs-256.10/lib/libsystemd.so.0
Call Stack (most recent call first):
  sources/cmake_install.cmake:182 (include)
  cmake_install.cmake:52 (include)


make: *** [Makefile:120: install] Error 1

```

package.nix (it's messy a bit):
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  alsa-lib,
  flatbuffers,
  libjpeg_turbo,
  mbedtls,
  mdns,
  pipewire,
  qt6Packages,
  qmqtt,
  xz,
  sdbus-cpp,
  libayatana-appindicator,
  libftdi,
  sdbus-cpp_2,
  libglibutil,
  libcomps,
  systemdMinimal,
  pkgs,
}:

let
  inherit (lib)
    cmakeBool
    ;
in

stdenv.mkDerivation rec {
  pname = "hyperhdr";
  version = "v21.0.0.0";

  src = fetchFromGitHub {
    owner = "awawa-dev";
    repo = "HyperHDR";
    ## rev = "master";
    # rev = "v21.0.0.0beta2";
    rev = "v21.0.0.0";
    sha256 = "sha256-i2oRmCv5MdKY+CC5rZn3makaWEYPFHrEAFX2yjpJ4Qo=";
    # sha256 = "sha256-jWCxOma/p4P78O18IQDPj0i3H3zmUvF1QTvDMfEp4eY=";
    
    #    sha256 = lib.fakeSha256;

    fetchSubmodules = true;
    deepClone = true;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    qt6Packages.wrapQtAppsHook
    systemdMinimal

    # sdbus-cpp
    
  ];

  cmakeFlags = [
    "-DPLATFORM=linux"
    # "-DCMAKE_BUILD_TYPE=Release"
    (cmakeBool "USE_SYSTEM_MQTT_LIBS" true)
    (cmakeBool "ENABLE_PIPEWIRE" true)
    (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
    (cmakeBool "USE_SYSTEM_MBEDTLS_LIBS" true)
  ];
# nix-shell -p libcomps
  buildInputs = with pkgs; [
    alsa-lib
    flatbuffers
    libcomps
    libjpeg_turbo
    libglibutil
    mdns
    mbedtls
    pipewire
    qmqtt
    qt6Packages.qtbase
    qt6Packages.qtserialport
    xz
    sdbus-cpp
    # sdbus-cpp_2
    libayatana-appindicator
    libftdi
    # e2fsprogs.out glib.out libgcc.lib systemd.out

    # systemd-minimal
    # systemdMinimal
  ];

  meta = with lib; {
    description = "Highly optimized open source ambient lighting implementation based on modern digital video and audio stream analysis for Windows, macOS and Linux (x86 and Raspberry Pi / ARM";
    homepage = "https://github.com/awawa-dev/HyperHDR";
    changelog = "https://github.com/awawa-dev/HyperHDR/blob/${src.rev}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ hexa ];
    mainProgram = "hyperhdr";
    platforms = platforms.linux;
  };
}


```

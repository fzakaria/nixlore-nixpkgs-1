From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 14:42:39 +0000
Message-ID: <323355.c2307239294@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307239294
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Nix expression that fetches hardinfo2 from the master branch, applies a one-line patch, and enables opengl benchmark:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  gtk3,
  json-glib,
  lerc,
  libdatrie,
  libepoxy,
  libnghttp2,
  libpsl,
  libselinux,
  libsepol,
  libsoup_3,
  libsysprof-capture,
  libthai,
  libxkbcommon,
  pcre2,
  sqlite,
  util-linux,
  wrapGAppsHook,
  xorg,
  libsForQt5,
}:

stdenv.mkDerivation rec {
  pname = "hardinfo2";
  version = "2.1.11+dev";

  src = fetchFromGitHub {
    owner = "hardinfo2";
    repo = "hardinfo2";
    rev = "96d27e70fa410408a0740bde1172dc15668e8c13";  # master @ Fri Aug 23 13:26:19 2024 +0200
    hash = "sha256-pi+OtaQqAcFhr/I2yhtp8xVdM+8kGfc/M4RelBgNW08=";
  };
  #src = ~/inbox/hardinfo2;

  patches = [
    (builtins.toFile "hardinfo2.patch" ''
      diff --git a/CMakeLists.txt b/CMakeLists.txt
      index 9f55890..b419c77 100644
      --- a/CMakeLists.txt
      +++ b/CMakeLists.txt
      @@ -550,7 +550,7 @@ configure_file(hardinfo2.desktop.cmake ''${CMAKE_BINARY_DIR}/hardinfo2.desktop @ON
       
       if(HARDINFO2_SERVICE)
           #cannot use CMAKE_INSTALL_LIBDIR due to distros with dual lib (arch)-gnu-linux,lib64
      -    set(CMAKE_INSTALL_SERVICEDIR "/usr/lib")
      +    set(CMAKE_INSTALL_SERVICEDIR "/usr/lib" CACHE PATH "Path where the systemd service file gets installed")
           message("ServiceDir=" ''${CMAKE_INSTALL_SERVICEDIR})
       
           if(''${HARDINFO2_SYSTEMV})

    '')
  ];

  nativeBuildInputs = [
    cmake
    libsForQt5.wrapQtAppsHook
    pkg-config
    #wrapGAppsHook  # TODO: unneeded? remove?
  ];

  buildInputs = [
    gtk3
    json-glib
    #lerc  # TODO: unneeded?
    libdatrie
    libepoxy
    libnghttp2  # TODO: still not found -- cmake warns
    libpsl
    libselinux
    libsepol
    libsoup_3  # TODO: still not found -- cmake warns
    libsysprof-capture
    libthai
    #libxkbcommon  # TODO: unneeded?
    #pcre2  # TODO: unneeded?
    #sqlite  # TODO: unneeded?
    util-linux
    xorg.libXdmcp
    xorg.libXtst
    libsForQt5.qtbase
  ];

  hardeningDisable = [ "fortify" ];

  cmakeFlags = [
    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
    (lib.cmakeFeature "CMAKE_INSTALL_SERVICEDIR" "${placeholder "out"}/lib")
  ];

  meta = {
    description = "System Information and Benchmark for Linux Systems ";
    homepage = "http://www.hardinfo2.org";
    license = with lib.licenses; [
      gpl2Plus
      gpl3Plus
      lgpl2Plus
    ];
    maintainers = with lib.maintainers; [ ];
    platforms = lib.platforms.unix;
    mainProgram = "hardinfo2";
  };
}
```

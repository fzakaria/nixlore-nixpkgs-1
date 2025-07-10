From: "satk0" <satk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] Qt Design Studio
Date: Thu, 10 Jul 2025 16:52:50 +0000
Message-ID: <419978.c3058229492@nixpkgs.nixlore.dev>
In-Reply-To: <419978@nixpkgs.nixlore.dev>
References: <419978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419978#issuecomment-3058229492
X-GitHub-Login: satk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've tried this but it didn't work:

`flake.nix`:

```nix
{
  description = "QT Design Studio";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: 
    let
      # Helper to provide system-specific attributes
      pkgs = import nixpkgs { inherit system; };
    in {
        packages.default = pkgs.kdePackages.callPackage ./. {inherit pkgs; };
    }
  );
}
```

`default.nix`:

```nix
{ 
  pkgs,
  kdePackages,
  qtbase,
  fetchzip,
  stdenv,
  libsForQt5,
  ...
}:
let
  pname = "qtdesignstudio";
  components_version = "4.7";
  version = "4.7.2";
  components = fetchzip {
      name = "components";
      url = "https://github.com/qt-labs/qtquickdesigner-components/archive/refs/tags/qds-dev-${components_version}.zip";
      hash = "sha256-h++7z9InRtJ1S7Bh/0k7vD9iCeELHeepXHnEpDLUCg8=";
    };
  qds = fetchzip {
      name = "qds";
      url = "https://github.com/qt-creator/qt-creator/archive/refs/tags/qds/v${version}.zip";
      hash = "sha256-4VS7W2PuiQddi9ExYLEgV7KS/t6NduuzBUDSbTJ/l+w=";
    };
in
stdenv.mkDerivation rec {
  inherit pname version;

  srcs = [
    components
    qds
  ];

  sourceRoot = "${qds.name}";

  buildInputs = with kdePackages; [
      wrapQtAppsHook

      qtbase
      qtdeclarative
      qt5compat
    ];

  nativeBuildInputs = with pkgs; [
    cmake
    gnumake
  ];

  cmakeFlags = [
    "-DQt5_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5"
    "-DQt5Core_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5Core"
    "-DQt5DBus_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5DBus"
    "-DQt5Gui_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5Gui"
    "-DQt5Network_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5Network"
    "-DQt5Qml_DIR=${libsForQt5.qtdeclarative.dev}/lib/cmake/Qt5Qml"
    "-DQt5QmlModels_DIR=${libsForQt5.qtdeclarative.dev}/lib/cmake/Qt5QmlModels"
    "-DQt5Quick_DIR=${libsForQt5.qtdeclarative.dev}/lib/cmake/Qt5Quick"
    "-DQt5Widgets_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5Widgets"
    "-DQt5X11Extras_DIR=${libsForQt5.qtx11extras.dev}/lib/cmake/Qt5X11Extras"
    "-DQt5Xml_DIR=${libsForQt5.qtbase.dev}/lib/cmake/Qt5Xml"

     "-DCMAKE_BUILD_TYPE=Release"
     "-DSHOW_BUILD_DATE=ON"
     "-DWITH_ONLINE_DOCS=ON"
     "-DBUILD_DEVELOPER_DOCS=ON"
     "-DBUILD_DESIGNSTUDIO=ON"
     "-Wno-dev"
  ];

}
```

And ended up with the following error:
```
/build/qds/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp: In member function 'virtual QPixmap QrCodeImage>
/build/qds/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp:63:32: error: invalid use of incomplete type 'co>
   63 |         content = doc["content"].toString();
      |                                ^
In file included from /nix/store/l9kvcx3wna1bla7xpy1629hawjqmna4y-qtbase-6.9.0/include/QtCore/qobject.h:18,
                 from /nix/store/g0ahmk2wixwwibdb49p29l69vhm6ymwa-qtdeclarative-6.9.0/include/QtQml/qqmlengine.h:8,
                 from /nix/store/g0ahmk2wixwwibdb49p29l69vhm6ymwa-qtdeclarative-6.9.0/include/QtQuick/qquickimagepr>
                 from /nix/store/g0ahmk2wixwwibdb49p29l69vhm6ymwa-qtdeclarative-6.9.0/include/QtQuick/QQuickImagePr>
                 from /build/qds/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.h:9,
                 from /build/qds/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp:4:
/nix/store/l9kvcx3wna1bla7xpy1629hawjqmna4y-qtbase-6.9.0/include/QtCore/qmetatype.h:1544:1: note: forward declarati>
 1544 | QT_FOR_EACH_STATIC_CORE_CLASS(QT_FORWARD_DECLARE_STATIC_TYPES_ITER)
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/qds/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp:64:38: error: invalid use of incomplete type 'co>
   64 |         foreground = doc["foreground"].toString();

```

I would appreciate any help cuz I am stuck 😕

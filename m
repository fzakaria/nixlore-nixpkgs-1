From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dekko: init at 0.4.1
Date: Sun, 29 Dec 2024 12:56:18 +0000
Message-ID: <369062.c2564716558@nixpkgs.nixlore.dev>
In-Reply-To: <369062@nixpkgs.nixlore.dev>
References: <369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369062#issuecomment-2564716558
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working under the Debian UBPorts team currently, and Dekko was one of the projects we worked on these past few weeks. I'll attach the `default.nix` I used to test everything for future Nixpkgs packaging.

  default.nix
```nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  fetchurl,
  runCommand,
  accounts-qt,
  cmake,
  leveldb,
  lomiri,
  pkg-config,
  pyotherside,
  python3,
  qtbase,
  qtdeclarative,
  qtquickcontrols2,
  qtmessagingframework,
  qttools,
  qtwebengine,
  quickflux,
  signond,
  wrapQtAppsHook,
}:

let
  pylibs = python3.withPackages (ps: with ps; [
    markdown
    markupsafe
    cssutils
    jinja2
    pygments
    html2text
    importlib-metadata
    zipp
    soupsieve
  ]);
in
stdenv.mkDerivation (finalAttrs: {
  pname = "dekko";
  version = "local";

  src = ./.;

  patches = [
/*
    (runCommand "qmf-using-qt5_use_modules" {} ''
      cp ${../qmf/0001-Stop-using-qt5_use_modules.patch} $out
      substituteInPlace $out \
        --replace-fail ' a/' ' a/upstream/qmf/' \
        --replace-fail ' b/' ' b/upstream/qmf/'
    '')
*/
    (fetchurl {
      url = "https://salsa.debian.org/gber/dekko/-/raw/0881b7b96edb5c814fdd6c95b97aacefa046a42c/debian/patches/2002-Build-against-Debian-qmf.patch";
      hash = "sha256-mYMeONqCU503ee5UKJobbAMBpDt5VqPHRzQudlQxID8=";
    })
  ];

  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail 'COMMAND ''${QMAKE_EXECUTABLE} -query QT_INSTALL_QML' 'COMMAND echo "''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"'
  '';

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pkg-config
    (python3.withPackages (ps: with ps; [
      setuptools
    ]))
    qttools # lrelease
    wrapQtAppsHook
  ];

  buildInputs = [
    accounts-qt
    leveldb
    lomiri.lomiri-api
    lomiri.lomiri-content-hub
    lomiri.lomiri-indicator-network
    lomiri.qqc2-suru-style
    pyotherside
    qtbase
    qtdeclarative
    qtmessagingframework
    qtquickcontrols2
    qtwebengine
    # Currently borked still, see matrix room for details
    /*
    (quickflux.overrideAttrs (oa: {
      patches = (oa.patches or []) ++ [
        # Allow building as a real QML module
        # https://github.com/benlau/quickflux/pull/35
        (fetchpatch {
          name = "0001-quickflux-Support-building-shared-and-QML-module.patch";
          url = "https://github.com/benlau/quickflux/commit/77a92e6928b92b708d8c8634a34bca90a0d3d2de.patch";
          hash = "sha256-bRA87kwS7ItdLgDEtWIZkW2cHrUXumHvgzPtoNPCSX0=";
        })
        (fetchpatch {
          name = "0002-quickflux-Use-BUILD_SHARED_LIBS.patch";
          url = "https://github.com/benlau/quickflux/commit/c044027ca39bd48d60eb66ea4ec41ba56e5daacb.patch";
          hash = "sha256-KdwMTfpW3AM0uEdq0I/A4Pqy2JzIm8c9pn2L2weMKeA=";
        })
        (fetchpatch {
          name = "0003-quickflux-Configure-qmldir-with-@ONLY.patch";
          url = "https://github.com/benlau/quickflux/commit/68f1ec392a673d2d4d30238a047f0e5f1d7c732b.patch";
          hash = "sha256-uoqfaBjOnZEdcX15nfDvXSJ6FtcQnF1apJjAR6DL2uw=";
        })
        (fetchpatch {
          name = "0004-quickflux-Adjust-QT_IMPORTS_DIR-detection.patch";
          url = "https://github.com/benlau/quickflux/commit/96afd7aebb412ca484dff020e969fb92e26dfc5f.patch";
          hash = "sha256-LOiDi6mlptDjt+TgwvvYW/YVCyz1VllXWOqj1fxcqXs=";
        })
        (fetchpatch {
          name = "0005-quickflux-Fix-SOVERSION_MINOR-typo.patch";
          url = "https://github.com/benlau/quickflux/commit/a29c4d0769eb5a54d01dec8b064bc5167f947bd4.patch";
          hash = "sha256-z6NOeYm20cS2KqMruN0fpWvbdL780eEPw3iyA7DuO9c=";
        })
      ];

      # Overriding this to remove only a single --replace line, and add another one
      postPatch = ''
        # Don't hardcode static linking, let stdenv decide
        # Use GNUInstallDirs
        substituteInPlace CMakeLists.txt \
          --replace-fail 'DESTINATION include' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}' \
          --replace-fail 'exec_program(''${QMAKE_EXECUTABLE} ARGS "-query ''${VAR}"' 'exec_program(echo ARGS "-n ''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"'
      '';
    }))
    */
    signond
  ];

  cmakeFlags = [
    (lib.cmakeBool "CLICK_MODE" false)
    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
    (lib.cmakeFeature "DEKKO_PYTHON_DIR" "${pylibs}/${python3.sitePackages}")
    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Debug")
    (lib.cmakeBool "DEKKO_SYSTEM_QMF" true)
    (lib.cmakeBool "DEKKO_SYSTEM_QUICKFLUX" false)
  ];

  dontStrip = true;

  # No top-level tests
  doCheck = false;

  /*
  preFixup = ''
    qtWrapperArgs+=(
      --set DEKKO_PLUGINS $out/lib/dekko/plugins
    )
  '';
  */
})
```
Try applying https://gitlab.com/dekkan/dekko/-/merge_requests/147 (or prolly https://gitlab.com/gberh/dekko/-/commits/fix/cmake-ify, since I don't always cherry-pick Guido's patches immediately), which replaces the QBS build system with a more conventional CMake one and does many other changes to make packaging easier, and build with the vendored quickflux & qmf (our quickflux lacks a patch that hasn't been updated in the MR against the upstream, and system-installed qmf is unpackaged & not working perfectly on Debian).

---

Getting this into Nixpkgs isn't really high on my list of priorities, because I've been having issues with getting any of my email accounts registered with it.

I think it should also be put into `pkgs/by-name`, since it's not an official UBPorts project on their GitLab. (`meta.maintainers = lib.teams.lomiri.members` can stay if necessary though).

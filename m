From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt-metal: init at 0.59.1
Date: Mon, 30 Jun 2025 06:23:43 +0000
Message-ID: <421169.patch.34821176ef52@nixpkgs.nixlore.dev>
In-Reply-To: <421169@nixpkgs.nixlore.dev>
References: <421169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421169/commits/34821176ef52ebc2902686d93175b64fb442edb5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/deps.nix          | 130 +++++++++++++++++++++
 pkgs/by-name/tt/tt-metal/package.nix       | 101 ++++++++++++++++
 pkgs/by-name/tt/tt-metal/sfpi.nix          |  48 ++++++++
 pkgs/development/libraries/isl/generic.nix |   4 +-
 4 files changed, 281 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/tt/tt-metal/deps.nix
 create mode 100644 pkgs/by-name/tt/tt-metal/package.nix
 create mode 100644 pkgs/by-name/tt/tt-metal/sfpi.nix

diff --git a/pkgs/by-name/tt/tt-metal/deps.nix b/pkgs/by-name/tt/tt-metal/deps.nix
new file mode 100644
index 000000000000..af2f5dd7cc21
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/deps.nix
@@ -0,0 +1,130 @@
+{ fetchFromGitHub }:
+{
+  yaml-cpp = fetchFromGitHub {
+    owner = "jbeder";
+    repo = "yaml-cpp";
+    rev = "2f86d13775d119edbb69af52e5f566fd65c6953b";
+    hash = "sha256-GtUTbEaRR3+GfVkt3t8EsqBHVffVKOl8urtQTaHozIo=";
+  };
+  googletest = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    tag = "v1.13.0";
+    hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
+  };
+  reflect = fetchFromGitHub {
+    owner = "boost-ext";
+    repo = "reflect";
+    tag = "v1.2.6";
+    hash = "sha256-qjy5KyAm7/WeCyxMu/5QrBVjDSJPs0q/ZPyQwXp0WLA=";
+  };
+  magic_enum = fetchFromGitHub {
+    owner = "Neargye";
+    repo = "magic_enum";
+    tag = "v0.9.7";
+    hash = "sha256-P6fl/dcGOSE1lTJwZlimbvsTPelHwdQdZr18H4Zji20=";
+  };
+  fmt = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    tag = "11.1.4";
+    hash = "sha256-sUbxlYi/Aupaox3JjWFqXIjcaQa0LFjclQAOleT+FRA=";
+  };
+  range-v3 = fetchFromGitHub {
+    owner = "ericniebler";
+    repo = "range-v3";
+    tag = "0.12.0";
+    hash = "sha256-bRSX91+ROqG1C3nB9HSQaKgLzOHEFy9mrD2WW3PRBWU=";
+  };
+  pybind11 = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    tag = "v2.13.6";
+    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+  };
+  nlohmann_json = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    tag = "v3.11.3";
+    hash = "sha256-7F0Jon+1oWL7uqet5i1IgHX0fUw/+z0QwEcA3zs5xHg=";
+  };
+  xtl = fetchFromGitHub {
+    owner = "xtensor-stack";
+    repo = "xtl";
+    tag = "0.8.0";
+    hash = "sha256-hhXM2fG3Yl4KeEJlOAcNPVLJjKy9vFlI63lhbmIAsT8=";
+  };
+  xtensor = fetchFromGitHub {
+    owner = "xtensor-stack";
+    repo = "xtensor";
+    tag = "0.26.0";
+    hash = "sha256-gAGLb5NPT4jiIpXONqY+kalxKCFKFXlNqbM79x1lTKE=";
+  };
+  xtensor-blas = fetchFromGitHub {
+    owner = "xtensor-stack";
+    repo = "xtensor-blas";
+    tag = "0.22.0";
+    hash = "sha256-Lg6MjJbZUCMqv4eSiZQrLfJy/86RWQ9P85UfeIQJ6bk=";
+  };
+  benchmark = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    tag = "v1.9.1";
+    hash = "sha256-5xDg1duixLoWIuy59WT0r5ZBAvTR6RPP7YrhBYkMxc8=";
+  };
+  taskflow = fetchFromGitHub {
+    owner = "taskflow";
+    repo = "taskflow";
+    tag = "v3.7.0";
+    hash = "sha256-q2IYhG84hPIZhuogWf6ojDG9S9ZyuJz9s14kQyIc6t0=";
+  };
+  flatbuffers = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    tag = "v24.3.25";
+    hash = "sha256-uE9CQnhzVgOweYLhWPn2hvzXHyBbFiFVESJ1AEM3BmA=";
+  };
+  simd-everywhere = fetchFromGitHub {
+    owner = "simd-everywhere";
+    repo = "simde";
+    tag = "v0.8.2";
+    hash = "sha256-igjDHCpKXy6EbA9Mf6peL4OTVRPYTV0Y2jbgYQuWMT4=";
+  };
+  spdlog = fetchFromGitHub {
+    owner = "gabime";
+    repo = "spdlog";
+    tag = "v1.15.2";
+    hash = "sha256-9RhB4GdFjZbCIfMOWWriLAUf9DE/i/+FTXczr0pD0Vg=";
+  };
+  tt-logger = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-logger";
+    tag = "v1.1.3";
+    hash = "sha256-N7Rs6mrs800B7XONCOOxR8koVEMWakZ1f2pexRwnUh8=";
+  };
+  nanomsg = fetchFromGitHub {
+    owner = "nanomsg";
+    repo = "nng";
+    tag = "v1.8.0";
+    hash = "sha256-E2uosZrmxO3fqwlLuu5e36P70iGj5xUlvhEb+1aSvOA=";
+  };
+  libuv = fetchFromGitHub {
+    owner = "libuv";
+    repo = "libuv";
+    tag = "v1.48.0";
+    hash = "sha256-U68BmIQNpmIy3prS7LkYl+wvDJQNikoeFiKh50yQFoA=";
+  };
+  cxxopts = fetchFromGitHub {
+    owner = "jarro2783";
+    repo = "cxxopts";
+    rev = "dbf4c6a66816f6c3872b46cc6af119ad227e04e1";
+    hash = "sha256-2Z8DT9ihlmbiqCi8gcNzW4C5AUh4xCrpCKrGbRYcreQ=";
+  };
+  nanobind = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "nanobind";
+    tag = "v2.7.0";
+    fetchSubmodules = true;
+    hash = "sha256-ex5svqDp9XJtiNCxu0249ORL6LbG679U6PvKQaWANmE=";
+  };
+}
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
new file mode 100644
index 000000000000..e97680b4631d
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  callPackage,
+  pkg-config,
+  cmake,
+  ninja,
+  boost,
+  numactl,
+  mpi,
+  hwloc,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tt-metal";
+  version = "0.59.1";
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-metal";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-iDO9q79gurIpIR+6swywlxTe3XI/2ToZxz11EuXc0gI=";
+  };
+
+  cpm = fetchurl {
+    url = "https://github.com/cpm-cmake/CPM.cmake/releases/download/v0.40.2/CPM.cmake";
+    hash = "sha256-yM3DLAOBZTjOInge1ylk3IZLKjSjENO3EEgSpcotg10=";
+  };
+
+  sfpi = callPackage ./sfpi.nix { };
+
+  postUnpack = ''
+    mkdir -p "$sourceRoot/runtime"
+    ln -s "$sfpi" "$sourceRoot/runtime/sfpi"
+  '';
+
+  postPatch = ''
+    cp $cpm cmake/CPM.cmake
+    cp $cpm tt_metal/third_party/umd/cmake/CPM.cmake
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
+    (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
+  ];
+
+  preConfigure = ''
+    mkdir -p build/_deps
+    ${lib.concatMapAttrsStringSep "\n"
+      (name: src: "cp -r --no-preserve=ownership,mode ${src} build/_deps/${name}-src")
+      (
+        import ./deps.nix {
+          inherit fetchFromGitHub;
+        }
+      )
+    }
+    cp $cpm build/_deps/tt-logger-src/cmake/CPM.cmake
+  '';
+
+  # CMake install fails because "$out/include/tt-logger" tree does not exist.
+  preInstall = ''
+    mkdir -p $out/include
+    cp -r ../build/_deps/tt-logger-src/include/tt-logger $out/include/tt-logger
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/pkgconfig/magic_enum.pc \
+      --replace-fail 'includedir=''${prefix}/' "includedir="
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    numactl
+    boost
+    mpi
+    hwloc
+  ];
+
+  # Fixes the parallel hook crashing in the fixupPhase with no error.
+  noAuditTmpdir = true;
+
+  meta = {
+    description = "TT-NN operator library, and TT-Metalium low level kernel programming model";
+    homepage = "https://github.com/tenstorrent/tt-metal";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
new file mode 100644
index 000000000000..01459602e496
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchurl,
+  runCommand,
+  autoPatchelfHook,
+  ncurses,
+  isl_0_23,
+  mpfr,
+  libmpc,
+  xz,
+}:
+let
+  version = "6.12.0";
+in
+runCommand "sfpi-${version}"
+  {
+    inherit version;
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      ncurses
+      isl_0_23
+      mpfr
+      libmpc
+      xz
+    ];
+
+    src =
+      {
+        aarch64-linux = fetchurl {
+          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi-aarch64_Linux.txz";
+          hash = "sha256-4RGwYhsEGx1/ANBUmNeSQcdmMRjFXN8Bg3DICLF6d5o=";
+        };
+        x86_64-linux = fetchurl {
+          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi-x86_64_Linux.txz";
+          hash = "sha256-hZvet4ErN1nNScjuU6YW7XEjvV9sR6xvb1IJjgMcXlg=";
+        };
+      }
+      ."${stdenv.hostPlatform.system}" or (throw "SFPI does not support ${stdenv.hostPlatform.system}");
+  }
+  ''
+    runPhase unpackPhase
+    cp -r ../"$sourceRoot" "$out"
+    runPhase fixupPhase
+  ''
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 77352080cc39..0ffec59b278c 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -27,9 +27,9 @@ stdenv.mkDerivation {
   inherit patches;
 
   strictDeps = true;
-  depsBuildBuild = lib.optionals (lib.versionAtLeast version "0.24") [ buildPackages.stdenv.cc ];
+  depsBuildBuild = lib.optionals (lib.versionAtLeast version "0.23") [ buildPackages.stdenv.cc ];
   nativeBuildInputs =
-    lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.24") [
+    lib.optionals (stdenv.hostPlatform.isRiscV && lib.versionOlder version "0.23") [
       autoreconfHook
     ]
     ++ [

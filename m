From: "Chan Siu Man" <siuman.chan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-table-chinese: 1.8.3 -> 1.8.12
Date: Fri, 06 Jun 2025 21:52:47 +0000
Message-ID: <414595.patch.af6b9fe6868c@nixpkgs.nixlore.dev>
In-Reply-To: <414595@nixpkgs.nixlore.dev>
References: <414595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414595/commits/af6b9fe6868c2a45871784842426b12f1ab5e149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/392191.

1. `github:definite/ibus-table-chinese` is deprecated by `github:mike-fabian/ibus-table-chinese`, as per the [README of github:definite/ibus-table-chinese](https://github.com/definite/ibus-table-chinese/blob/master/README).
2. `github:mike-fabian/ibus-table-chinese` is at `1.8.12`.
3. `github:mike-fabian/ibus-table-chinese` [removed the dependency on `cmake-fedora`](https://github.com/mike-fabian/ibus-table-chinese/commit/17239945c650cdeb289a9d36c1fceb2626060060).
4. This commit fixes `cmake` builds. (Which also fixes https://github.com/NixOS/nixpkgs/issues/392191.)
5. Optionally, this commit replaces `preBuild` and `postFixup` with `writableTmpDirAsHomeHook`.

(cherry picked from commit 34cd7596702ceb02bcd54f25e3c4628f5c855c1d)
---
 .../ibus-table-chinese/default.nix            | 56 +++----------------
 1 file changed, 9 insertions(+), 47 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
index 23341215e279..c87a32d9715d 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
@@ -1,78 +1,40 @@
 {
   lib,
   stdenv,
-  fetchgit,
   fetchFromGitHub,
   pkg-config,
   ibus,
   ibus-table,
   python3,
   cmake,
+  writableTmpDirAsHomeHook,
 }:
 
 let
   src = fetchFromGitHub {
-    owner = "definite";
+    owner = "mike-fabian";
     repo = "ibus-table-chinese";
-    rev = "3380c96b5230721e9b80685a719508c505b8137a";
-    hash = "sha256-Ymzkim1k6KQxcSX2LaczRsxV2DYCFxIWI5xulmhOrw8=";
-  };
-
-  cmakeFedoraSrc = fetchgit {
-    url = "https://pagure.io/cmake-fedora.git";
-    rev = "7d5297759aef4cd086bdfa30cf6d4b2ad9446992";
-    hash = "sha256-9uQbQ9hbiT+IpYh7guA4IOOIiLeeYuWc2EntePuWqVc=";
+    rev = "3a416012f3b898fe17225925f59d0672a8a0c0db";
+    sha256 = "sha256-KA4jRSlQ78IeP7od3VtgdR58Z/6psNkMCVwvg3vhFIM=";
   };
 in
 stdenv.mkDerivation {
   pname = "ibus-table-chinese";
-  version = "1.8.3";
-
-  srcs = [
-    src
-    cmakeFedoraSrc
-  ];
+  version = "1.8.12";
 
-  sourceRoot = src.name;
+  inherit src;
 
-  postUnpack = ''
-    chmod u+w -R ${cmakeFedoraSrc.name}
-    mv ${cmakeFedoraSrc.name}/* source/cmake-fedora
-  '';
-
-  preConfigure = ''
-    # cmake script needs ./Modules folder to link to cmake-fedora
-    ln -s cmake-fedora/Modules ./
-  '';
-
-  # Fails when writing to /prj_info.cmake in https://pagure.io/cmake-fedora/blob/master/f/Modules/ManageVersion.cmake
-  cmakeFlags = [
-    "-DPRJ_INFO_CMAKE_FILE=/dev/null"
-    "-DPRJ_DOC_DIR=REPLACE"
-    "-DDATA_DIR=share"
-  ];
-  # Must replace PRJ_DOC_DIR with actual share/ folder for ibus-table-chinese
-  # Otherwise it tries to write to /ibus-table-chinese if not defined (!)
   postConfigure = ''
-    substituteInPlace cmake_install.cmake --replace '/build/source/REPLACE' $out/share/ibus-table-chinese
+    substituteInPlace cmake_install.cmake --replace-fail /var/empty $out
+    substituteInPlace CMakeLists.txt --replace-fail /var/empty $out
   '';
   # Fails otherwise with "no such file or directory: <table>.txt"
   dontUseCmakeBuildDir = true;
-  # Fails otherwise sometimes with
-  # FileExistsError: [Errno 17] File exists: '/build/tmp.BfVAUM4llr/ibus-table-chinese/.local/share/ibus-table'
-  enableParallelBuilding = false;
-
-  preBuild = ''
-    export HOME=$(mktemp -d)/ibus-table-chinese
-  '';
-
-  postFixup = ''
-    rm -rf $HOME
-  '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [

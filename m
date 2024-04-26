From: "RobWalt" <robwalter96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix: remove installPhase, buildInputs => nativeBuildInputs
Date: Fri, 26 Apr 2024 13:01:18 +0000
Message-ID: <306971.patch.e8a0df1ab82d@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971/commits/e8a0df1ab82d7aa3a1237fd48abb6ddc1399a039
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/energyplus/package.nix | 23 ++++-------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
index 1038f7579357..332016deb0c5 100644
--- a/pkgs/by-name/en/energyplus/package.nix
+++ b/pkgs/by-name/en/energyplus/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  patchelf,
   python3,
 }:
 stdenv.mkDerivation rec {
@@ -16,29 +17,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-g8lWijcZvNkFclSiStU+7HWfm+F8LobP2kIJNV6zczE=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     cmake
     python3
   ];
 
-  installPhase = ''
-    mkdir -p $out
-    export SRC=$(pwd)
-
-    cd $out
-    cmake $SRC
-
-    cd $SRC
-    make -j 32
-
-    mkdir -p $out/lib
-    cp -R $SRC/Products/* $out/lib
-
-    mkdir -p $out/bin
-    cp $out/lib/"${pname}-${version}" $out/bin/energyplus
-  '';
-
-  # It might be desirable to do the fixup. According to the error message this would probably involve ${removeReferencesTo}/bin/remove-references-to ?
+  # this removes references to libenergyplus which are needed.
+  # At the time of writing this I don't know how else to solve this
   dontFixup = true;
 
   meta = with lib; {

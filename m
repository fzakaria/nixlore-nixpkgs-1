From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpmmanager: 0.8.1 -> 0.9.0
Date: Mon, 03 Mar 2025 11:05:14 +0000
Message-ID: <386676.patch.b50dacf1f15e@nixpkgs.nixlore.dev>
In-Reply-To: <386676@nixpkgs.nixlore.dev>
References: <386676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386676/commits/b50dacf1f15e7f8abccf41f308fc7cae5b160eb6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tpmmanager/default.nix | 25 ++++++-------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
index 0e25349d2f33..2164b56642b8 100644
--- a/pkgs/applications/misc/tpmmanager/default.nix
+++ b/pkgs/applications/misc/tpmmanager/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   qtbase,
   qmake,
   wrapQtAppsHook,
@@ -10,28 +9,16 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.1";
   pname = "tpmmanager";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Rohde-Schwarz";
     repo = "TPMManager";
-    rev = "v${version}";
-    sha256 = "sha256-UZYn4ssbvLpdB0DssT7MXqQZCu1KkLf/Bsb45Rvgm+E=";
+    tag = "v${version}";
+    hash = "sha256-FhdrUJQq4us6BT8CxgWqWiXnbl900204yjyS3nnQACU=";
   };
 
-  patches = [
-    # build with Qt5
-    (fetchpatch {
-      url = "https://github.com/Rohde-Schwarz/TPMManager/commit/f62c0f2de2097af9b504c80d6193818e6e4ca84f.patch";
-      sha256 = "sha256-gMhDNN2UkX2lJf/oJEzOkCvF6+EGdIj9xwtXb1rCeys=";
-    })
-    (fetchpatch {
-      url = "https://github.com/Rohde-Schwarz/TPMManager/commit/c287a841ac6b057ed35799949211866b9f533561.patch";
-      sha256 = "sha256-2ZyUml8Q9bKQLVZWr18AzLt8VYLICXH9VDeq6B5Xfto=";
-    })
-  ];
-
   nativeBuildInputs = [
     qmake
     wrapQtAppsHook
@@ -43,6 +30,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install -Dpm755 -D bin/tpmmanager $out/bin/tpmmanager
 
@@ -56,6 +45,8 @@ stdenv.mkDerivation rec {
     Exec=$out/bin/tpmmanager
     Terminal=false
     EOF
+
+    runHook postInstall
   '';
 
   meta = {
@@ -64,6 +55,6 @@ stdenv.mkDerivation rec {
     mainProgram = "tpmmanager";
     license = lib.licenses.gpl2;
     maintainers = [ ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
 }

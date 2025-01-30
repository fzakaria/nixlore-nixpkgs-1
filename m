From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr: Fix gui option
Date: Thu, 30 Jan 2025 13:15:19 +0000
Message-ID: <377971.patch.df3bab203a1b@nixpkgs.nixlore.dev>
In-Reply-To: <377971@nixpkgs.nixlore.dev>
References: <377971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377971/commits/df3bab203a1b04fa8263c357b02ae1baf591f629
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 86117c35fa38..a3f3aa7cef35 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -10,11 +10,10 @@
   python3Packages,
   icestorm,
   trellis,
+  libGL,
   llvmPackages,
-
   enableGui ? false,
-  wrapQtAppsHook ? null,
-  qtbase ? null,
+  libsForQt5 ? null,
   OpenGL ? null,
 }:
 
@@ -47,6 +46,8 @@ in
 stdenv.mkDerivation rec {
   inherit pname version;
 
+  enableParallelBuilding = true;
+
   srcs = [
     main_src
     test_src
@@ -65,14 +66,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     python3
-  ] ++ (lib.optional enableGui wrapQtAppsHook);
+  ] ++ (lib.optional enableGui libsForQt5.wrapQtAppsHook);
   buildInputs =
     [
       boostPython
       eigen
       python3Packages.apycula
     ]
-    ++ (lib.optional enableGui qtbase)
+    ++ (lib.optionals enableGui [ libsForQt5.qtbase libGL ])
     ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
 
   cmakeFlags =

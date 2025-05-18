From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: 1.2.0 -> 1.3.0
Date: Sun, 18 May 2025 22:37:42 +0000
Message-ID: <408534.patch.cb222fb899d7@nixpkgs.nixlore.dev>
In-Reply-To: <408534@nixpkgs.nixlore.dev>
References: <408534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408534/commits/cb222fb899d7a99860054276788495d120835633
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://librepcb.org/blog/2025-03-24_release_1.3.0/

Of note, this now uses rustc/cargo to build.

Resolves: #404910 (Update request)
Closes: #405549 (previous PR)
---
 .../science/electronics/librepcb/default.nix   | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index ef645d36b079..6a706e5a81c4 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -10,17 +10,20 @@
   libGLU,
   cmake,
   wrapQtAppsHook,
+  rustPlatform,
+  cargo,
+  rustc,
 }:
 
 stdenv.mkDerivation rec {
   pname = "librepcb";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    hash = "sha256-/Hw7ZTv2CbDcKuyI27wC46IxCcTnrXDS/Mf7csUTc7w=";
+    hash = "sha256-J4y0ikZNuOguN9msmEQzgcY0/REnOEOoDkY/ga+Cfd8=";
     fetchSubmodules = true;
   };
 
@@ -32,9 +35,20 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
     opencascade-occt
     libGLU
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
   ];
   buildInputs = [ qtbase ];
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    sourceRoot = "source/${cargoRoot}";
+    hash = "sha256-1td3WjxbDq2lX7c0trpYRhO82ChNAG/ZABBRsekYtq4=";
+  };
+
+  cargoRoot = "libs/librepcb/rust-core";
+
   meta = with lib; {
     description = "Free EDA software to develop printed circuit boards";
     homepage = "https://librepcb.org/";

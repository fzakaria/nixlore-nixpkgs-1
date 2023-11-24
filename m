From: "Jake Arkinstall" <65358059+jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Address further changes suggested by @sikmir
Date: Fri, 24 Nov 2023 17:42:29 +0000
Message-ID: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
In-Reply-To: <269686@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686/commits/4aa075d68c9af19aea2283ea15a358c9603775f1
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qcustomplot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
index 9e8052ed64a1..6ee57447c44b 100644
--- a/pkgs/applications/graphics/qcustomplot/default.nix
+++ b/pkgs/applications/graphics/qcustomplot/default.nix
@@ -1,14 +1,14 @@
 { stdenv, lib, fetchurl, qt5, gcc, cmake, pkg-config }:
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "qcustomplot";
   version = "2.1.1";
   src = fetchurl {
-    url = "https://www.qcustomplot.com/release/2.1.1/QCustomPlot-source.tar.gz";
+    url = "https://www.qcustomplot.com/release/${version}/QCustomPlot-source.tar.gz";
     sha256 = "sha256:Xi0i3sd5248B81fL2yXlT7z5ca2u516ujXrSRESHGC8=";
   };
   patches = [ ./add-cmake.patch ];
   cmakeFlags = [ "-DUSE_QT_VERSION=5" ];
-  nativeBuildInputs = [ gcc cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config ];
   dontWrapQtApps = true;
   buildInputs = [ qt5.qtbase ];
   meta = with lib; {

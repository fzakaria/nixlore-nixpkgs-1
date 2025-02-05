From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.selenium: fix packaging for fedcm
Date: Wed, 05 Feb 2025 09:06:06 +0000
Message-ID: <379545.patch.927d931bfe21@nixpkgs.nixlore.dev>
In-Reply-To: <379545@nixpkgs.nixlore.dev>
References: <379545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379545/commits/927d931bfe217e2635e68bd5ec35dd5874a34168
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/SeleniumHQ/selenium/pull/14823

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/selenium/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index 356d8f5598da..a3a036779031 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   selenium-manager,
   setuptools,
@@ -32,7 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-b5xwuZ4lcwLbGhJuEmHYrFXoaTW/M0ABdK3dvbpj8oM=";
   };
 
-  patches = [ ./dont-build-the-selenium-manager.patch ];
+  patches = [
+    ./dont-build-the-selenium-manager.patch
+    # https://github.com/SeleniumHQ/selenium/pull/14823
+    (fetchpatch {
+      url = "https://github.com/SeleniumHQ/selenium/commit/0e5bc8ebd648a60087112e3dfedbeb2bfe41f4e8.diff?full_index=1";
+      sha256 = "sha256-8RkleNFskobF2oVeveRTYSgO2P3Npws3GsyvUTvVqL0=";
+    })
+  ];
 
   preConfigure = ''
     cd py

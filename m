From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cmakeMinimal: avoid libssh2 dependency
Date: Mon, 02 Jun 2025 15:57:54 +0000
Message-ID: <413275.patch.599643b15f4f@nixpkgs.nixlore.dev>
In-Reply-To: <413275@nixpkgs.nixlore.dev>
References: <413275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413275/commits/599643b15f4f93a0a44d217585fa7ff6bb08e9eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index b4e3749dce91..b6dbb6747770 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -50,10 +50,22 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString qt5UI "-qt5UI";
   version = "3.31.7";
 
-  src = fetchurl {
-    url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ptLrHr65kTDf5j71o0DD/bEUMczj18oUhSTBJZJM6mg=";
-  };
+  src =
+    let
+      # detect bootstrapping fetchurl and avoid the override there as it isn't overridable
+      fetchurl' =
+        if lib.isAttrs fetchurl then
+          fetchurl.override {
+            # avoid infinite recursion through curl -> libssh2 -> cmakeMinimal
+            curl = curlMinimal;
+          }
+        else
+          fetchurl;
+    in
+    fetchurl' {
+      url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
+      hash = "sha256-ptLrHr65kTDf5j71o0DD/bEUMczj18oUhSTBJZJM6mg=";
+    };
 
   patches =
     [

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] imageworsener: modernize
Date: Sat, 06 Jul 2024 18:49:30 +0000
Message-ID: <325095.patch.02083c79cfa2@nixpkgs.nixlore.dev>
In-Reply-To: <325095@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095/commits/02083c79cfa2a85491f2b5bf38793a023753591b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imageworsener/package.nix | 24 +++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
index ab203ea62ea9..81758fe73438 100644
--- a/pkgs/by-name/im/imageworsener/package.nix
+++ b/pkgs/by-name/im/imageworsener/package.nix
@@ -8,12 +8,12 @@
   libwebp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "imageworsener";
   version = "1.3.5";
 
   src = fetchurl {
-    url = "https://entropymine.com/${pname}/${pname}-${version}.tar.gz";
+    url = "https://entropymine.com/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-p/u2XFreZ9nrwy5SxYmIpPmGuswAjJAh/ja1mEZtXI0=";
   };
 
@@ -33,20 +33,24 @@ stdenv.mkDerivation rec {
     libwebp
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  __structuredAttrs = true;
+
+  meta = {
     description = "Raster image scaling and processing utility";
     homepage = "https://entropymine.com/imageworsener/";
-    changelog = "https://github.com/jsummers/${pname}/blob/${version}/changelog.txt";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      emily
-      smitop
+    changelog = "https://github.com/jsummers/${finalAttrs.pname}/blob/${finalAttrs.version}/changelog.txt";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.emily
+      lib.maintainers.smitop
     ];
     mainProgram = "imagew";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
-}
+})

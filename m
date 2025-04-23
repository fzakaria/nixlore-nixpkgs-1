From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fulcrum: 1.11.1 -> 1.12.0.1
Date: Wed, 23 Apr 2025 23:51:07 +0000
Message-ID: <401267.patch.05f9554f6ccc@nixpkgs.nixlore.dev>
In-Reply-To: <401267@nixpkgs.nixlore.dev>
References: <401267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401267/commits/05f9554f6ccc2cab1bd4e2e82e33978ec989e9d1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cculianu/Fulcrum/compare/v1.11.1...v1.12.0.1
---
 .../blockchains/fulcrum/default.nix           | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/blockchains/fulcrum/default.nix b/pkgs/applications/blockchains/fulcrum/default.nix
index b52c720267e5..5118f7880721 100644
--- a/pkgs/applications/blockchains/fulcrum/default.nix
+++ b/pkgs/applications/blockchains/fulcrum/default.nix
@@ -8,17 +8,18 @@
   qtbase,
   rocksdb_7_10,
   zeromq,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fulcrum";
-  version = "1.11.1";
+  version = "1.12.0.1";
 
   src = fetchFromGitHub {
     owner = "cculianu";
     repo = "Fulcrum";
-    rev = "v${version}";
-    sha256 = "sha256-+hBc7jW1MVLVjYXNOV7QvFJJpZ5RzW5/c9NdqOXrsj0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/RlvbZ6/f0Jxj6oCeHjGWqlktvtNUNczOXi2/wYw2LQ=";
   };
 
   nativeBuildInputs = [
@@ -26,8 +27,6 @@ stdenv.mkDerivation rec {
     qmake
   ];
 
-  dontWrapQtApps = true; # no GUI
-
   buildInputs = [
     python3
     qtbase
@@ -35,11 +34,15 @@ stdenv.mkDerivation rec {
     zeromq
   ];
 
-  meta = with lib; {
+  dontWrapQtApps = true; # no GUI
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Fast & nimble SPV server for Bitcoin Cash & Bitcoin BTC";
     homepage = "https://github.com/cculianu/Fulcrum";
-    maintainers = with maintainers; [ prusnak ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ prusnak ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
   };
-}
+})

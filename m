From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmscout-server: 3.1.0 -> 3.1.5
Date: Tue, 20 May 2025 20:15:56 +0000
Message-ID: <409176.patch.9e5d98ae0649@nixpkgs.nixlore.dev>
In-Reply-To: <409176@nixpkgs.nixlore.dev>
References: <409176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409176/commits/9e5d98ae0649cfc08f58659ff7d6ea3f76c9d8dd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rinigus/osmscout-server/compare/3.1.0...3.1.5
---
 .../misc/osmscout-server/default.nix          | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
index c7680b8f2dfb..00719698e9b8 100644
--- a/pkgs/applications/misc/osmscout-server/default.nix
+++ b/pkgs/applications/misc/osmscout-server/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
   pkg-config,
   qmake,
   qttools,
+  wrapQtAppsHook,
   boost,
   kirigami2,
   kyotocabinet,
@@ -24,19 +25,19 @@ let
   date = fetchFromGitHub {
     owner = "HowardHinnant";
     repo = "date";
-    rev = "a2fdba1adcb076bf9a8343c07524afdf09aa8dcc";
-    sha256 = "00sf1pbaz0g0gsa0dlm23lxk4h46xm1jv1gzbjj5rr9sf1qccyr5";
+    rev = "a45ea7c17b4a7f320e199b71436074bd624c9e15";
+    hash = "sha256-Mq7Yd+y8M3JNG9BEScwVEmxGWYEy6gaNNSlTGgR9LB4=";
   };
 in
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "osmscout-server";
-  version = "3.1.0";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "rinigus";
     repo = "osmscout-server";
-    rev = version;
-    hash = "sha256-GqUXHn3ZK8gdDlm3TitEp/jhBpQoVeQZUCfAyiyrDEg=";
+    tag = finalAttrs.version;
+    hash = "sha256-gmAHX7Gt2oAvTSTCypAjzI5a9TWOPDAYAMD1i1fJVUY=";
     fetchSubmodules = true;
   };
 
@@ -44,7 +45,9 @@ mkDerivation rec {
     qmake
     pkg-config
     qttools
+    wrapQtAppsHook
   ];
+
   buildInputs = [
     kirigami2
     qtquickcontrols2
@@ -67,11 +70,11 @@ mkDerivation rec {
     "CONFIG+=disable_mapnik" # Disable the optional mapnik backend
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Maps server providing tiles, geocoder, and router";
     homepage = "https://github.com/rinigus/osmscout-server";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.Thra11 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.Thra11 ];
+    platforms = lib.platforms.linux;
   };
-}
+})

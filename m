From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:07 +0000
Message-ID: <594068.patch.4218c0ca143f@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/4218c0ca143f738c5c53762c7d974efba5843071
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index ccc847be188f..d36ff8efb218 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (
   args
   // {
     inherit pname version src;
+    pos = args.pos or builtins.unsafeGetAttrPos "pname" args;
     patches = args.patches or patches.${pname} or [ ];
 
     buildInputs =
@@ -65,15 +66,7 @@ stdenv.mkDerivation (
     dontWrapQtApps = args.dontWrapQtApps or true;
 
     __structuredAttrs = true;
-  }
-)
-// {
-  meta =
-
-    let
-      pos = builtins.unsafeGetAttrPos "pname" args;
-    in
-    {
+    meta = {
       homepage = "https://www.qt.io/";
       description = "Cross-platform application framework for C++";
       license = with lib.licenses; [
@@ -86,7 +79,7 @@ stdenv.mkDerivation (
         nickcao
       ];
       platforms = lib.platforms.unix;
-      position = "${pos.file}:${toString pos.line}";
     }
     // (args.meta or { });
-}
+  }
+)

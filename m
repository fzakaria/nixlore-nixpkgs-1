From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup! various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:03 +0000
Message-ID: <594068.patch.971ec8511ab5@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/971ec8511ab55341f6b76958bc2e4b7856e3b9d5
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 46 ++++++++++----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 70ef7a4da188..ccc847be188f 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -66,27 +66,27 @@ stdenv.mkDerivation (
 
     __structuredAttrs = true;
   }
-  // {
-    meta =
-
-      let
-        pos = builtins.unsafeGetAttrPos "pname" args;
-      in
-      {
-        homepage = "https://www.qt.io/";
-        description = "Cross-platform application framework for C++";
-        license = with lib.licenses; [
-          fdl13Plus
-          gpl2Plus
-          lgpl21Plus
-          lgpl3Plus
-        ];
-        maintainers = with lib.maintainers; [
-          nickcao
-        ];
-        platforms = lib.platforms.unix;
-        position = "${pos.file}:${toString pos.line}";
-      }
-      // (args.meta or { });
-  }
 )
+// {
+  meta =
+
+    let
+      pos = builtins.unsafeGetAttrPos "pname" args;
+    in
+    {
+      homepage = "https://www.qt.io/";
+      description = "Cross-platform application framework for C++";
+      license = with lib.licenses; [
+        fdl13Plus
+        gpl2Plus
+        lgpl21Plus
+        lgpl3Plus
+      ];
+      maintainers = with lib.maintainers; [
+        nickcao
+      ];
+      platforms = lib.platforms.unix;
+      position = "${pos.file}:${toString pos.line}";
+    }
+    // (args.meta or { });
+}

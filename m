From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6.qtModule: format
Date: Wed, 30 Oct 2024 21:29:56 +0000
Message-ID: <352466.patch.00ccbae1873c@nixpkgs.nixlore.dev>
In-Reply-To: <352466@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466/commits/00ccbae1873c5041228be1b52060ab561ba172a4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 98 +++++++++++++-------
 1 file changed, 63 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 610649497ba8..b7b733e8f60a 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, apple-sdk_qt
-, cmake
-, ninja
-, perl
-, moveBuildTree
-, srcs
-, patches ? [ ]
+{
+  lib,
+  stdenv,
+  apple-sdk_qt,
+  cmake,
+  ninja,
+  perl,
+  moveBuildTree,
+  srcs,
+  patches ? [ ],
 }:
 
 args:
@@ -16,34 +17,61 @@ let
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
 in
-stdenv.mkDerivation (args // {
-  inherit pname version src;
-  patches = args.patches or patches.${pname} or [ ];
+stdenv.mkDerivation (
+  args
+  // {
+    inherit pname version src;
+    patches = args.patches or patches.${pname} or [ ];
 
-  buildInputs =
-    args.buildInputs or [ ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_qt ];
-  nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ cmake ninja perl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
-  propagatedBuildInputs =
-    (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or []) ++
-    (args.propagatedBuildInputs or []);
+    buildInputs =
+      args.buildInputs or [ ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_qt ];
+    nativeBuildInputs =
+      (args.nativeBuildInputs or [ ])
+      ++ [
+        cmake
+        ninja
+        perl
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
+    propagatedBuildInputs =
+      (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
+      ++ (args.propagatedBuildInputs or [ ]);
 
-  moveToDev = false;
+    moveToDev = false;
 
-  outputs = args.outputs or [ "out" "dev" ];
-  separateDebugInfo = args.separateDebugInfo or true;
+    outputs =
+      args.outputs or [
+        "out"
+        "dev"
+      ];
 
-  dontWrapQtApps = args.dontWrapQtApps or true;
-}) // {
-  meta = with lib; let
-    pos = builtins.unsafeGetAttrPos "pname" args;
-  in {
-    homepage = "https://www.qt.io/";
-    description = "Cross-platform application framework for C++";
-    license = with licenses; [ fdl13Plus gpl2Plus lgpl21Plus lgpl3Plus ];
-    maintainers = with maintainers; [ milahu nickcao ];
-    platforms = platforms.unix;
-    position = "${pos.file}:${toString pos.line}";
-  } // (args.meta or { });
+    separateDebugInfo = args.separateDebugInfo or true;
+
+    dontWrapQtApps = args.dontWrapQtApps or true;
+  }
+)
+// {
+  meta =
+    with lib;
+    let
+      pos = builtins.unsafeGetAttrPos "pname" args;
+    in
+    {
+      homepage = "https://www.qt.io/";
+      description = "Cross-platform application framework for C++";
+      license = with licenses; [
+        fdl13Plus
+        gpl2Plus
+        lgpl21Plus
+        lgpl3Plus
+      ];
+      maintainers = with maintainers; [
+        milahu
+        nickcao
+      ];
+      platforms = platforms.unix;
+      position = "${pos.file}:${toString pos.line}";
+    }
+    // (args.meta or { });
 }

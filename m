From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qt6.qtModule: support finalAttrs
Date: Wed, 30 Oct 2024 21:29:57 +0000
Message-ID: <352466.patch.5390b6dc3cd1@nixpkgs.nixlore.dev>
In-Reply-To: <352466@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466/commits/5390b6dc3cd16c318bdb29a984c870de66036ec4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://www.github.com/NixOS/nixpkgs/pull/331398
---
 pkgs/development/libraries/qt-6/qtModule.nix | 122 ++++++++++---------
 1 file changed, 65 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index b7b733e8f60a..92197a351994 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -10,68 +10,76 @@
   patches ? [ ],
 }:
 
-args:
+fnOrAttrs:
 
 let
-  inherit (args) pname;
-  version = args.version or srcs.${pname}.version;
-  src = args.src or srcs.${pname}.src;
-in
-stdenv.mkDerivation (
-  args
-  // {
-    inherit pname version src;
-    patches = args.patches or patches.${pname} or [ ];
+  transformArgs =
+    finalAttrs: args:
+    args
+    // {
+
+      version = args.version or srcs.${args.pname}.version;
+      src = args.src or srcs.${args.pname}.src;
+
+      patches = args.patches or patches.${args.pname} or [ ];
 
-    buildInputs =
-      args.buildInputs or [ ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_qt ];
-    nativeBuildInputs =
-      (args.nativeBuildInputs or [ ])
-      ++ [
-        cmake
-        ninja
-        perl
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
-    propagatedBuildInputs =
-      (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
-      ++ (args.propagatedBuildInputs or [ ]);
+      buildInputs =
+        args.buildInputs or [ ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_qt ];
+      nativeBuildInputs =
+        (args.nativeBuildInputs or [ ])
+        ++ [
+          cmake
+          ninja
+          perl
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
+      propagatedBuildInputs =
+        (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
+        ++ (args.propagatedBuildInputs or [ ]);
 
-    moveToDev = false;
+      moveToDev = false;
 
-    outputs =
-      args.outputs or [
-        "out"
-        "dev"
-      ];
+      outputs =
+        args.outputs or [
+          "out"
+          "dev"
+        ];
+      separateDebugInfo = args.separateDebugInfo or true;
 
-    separateDebugInfo = args.separateDebugInfo or true;
+      dontWrapQtApps = args.dontWrapQtApps or true;
 
-    dontWrapQtApps = args.dontWrapQtApps or true;
-  }
+      meta =
+        with lib;
+        let
+          pos = builtins.unsafeGetAttrPos "pname" args;
+        in
+        {
+          homepage = "https://www.qt.io/";
+          description = "Cross-platform application framework for C++";
+          license = with licenses; [
+            fdl13Plus
+            gpl2Plus
+            lgpl21Plus
+            lgpl3Plus
+          ];
+          maintainers = with maintainers; [
+            milahu
+            nickcao
+          ];
+          platforms = platforms.unix;
+          position = "${pos.file}:${toString pos.line}";
+        }
+        // (args.meta or { });
+
+    };
+in
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    args = if lib.isFunction fnOrAttrs then fnOrAttrs (args' // finalAttrs) else fnOrAttrs;
+    args' = transformArgs finalAttrs args;
+  in
+  args'
 )
-// {
-  meta =
-    with lib;
-    let
-      pos = builtins.unsafeGetAttrPos "pname" args;
-    in
-    {
-      homepage = "https://www.qt.io/";
-      description = "Cross-platform application framework for C++";
-      license = with licenses; [
-        fdl13Plus
-        gpl2Plus
-        lgpl21Plus
-        lgpl3Plus
-      ];
-      maintainers = with maintainers; [
-        milahu
-        nickcao
-      ];
-      platforms = platforms.unix;
-      position = "${pos.file}:${toString pos.line}";
-    }
-    // (args.meta or { });
-}

From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] plantuml-c4: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Sun, 22 Sep 2024 14:47:01 +0000
Message-ID: <343735.patch.775c4ad4390d@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/775c4ad4390d97e201ce5784df3eb09b577e5df1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-c4/package.nix  | 86 ++++++++++++++++++++++++
 pkgs/tools/misc/plantuml/plantuml-c4.nix | 74 --------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 86 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/pl/plantuml-c4/package.nix
 delete mode 100644 pkgs/tools/misc/plantuml/plantuml-c4.nix

diff --git a/pkgs/by-name/pl/plantuml-c4/package.nix b/pkgs/by-name/pl/plantuml-c4/package.nix
new file mode 100644
index 000000000000..b28d13d1a788
--- /dev/null
+++ b/pkgs/by-name/pl/plantuml-c4/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  jre,
+  makeWrapper,
+  plantuml-c4,
+  plantuml,
+  runCommand,
+}:
+
+# The C4-PlantUML docs say that it suffices to run plantuml with the
+# -DRELATIVE_INCLUDE="..." arg to make plantuml find the C4 templates
+# when included like "!include C4_Container.puml".
+# Unfortunately, this is not sufficient in practise, when the path is not ".".
+# What helps is setting -Dplantuml.include.path="..." *before* the jar
+# parameter.
+# The -DRELATIVE_INCLUDE param then *still* needs to be set (*after* the jar
+# argument), because the C4 template vars check for existence of this variable
+# and if it is not set, reference paths in the internet.
+
+let
+  c4-lib = fetchzip {
+    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.8.0.zip";
+    hash = "sha256-pGtTFg7HcAFYPrjd+CAaxS4C6Cqaj94aq45v3NpiAxM=";
+  };
+
+  sprites = fetchzip {
+    url = "https://github.com/tupadr3/plantuml-icon-font-sprites/archive/fa3f885dbd45c9cd0cdf6c0e5e4fb51ec8b76582.zip";
+    hash = "sha256-lt9+NNMIaZSkKNsGyHoqXUCTlKmZFGfNYYGjer6X0Xc=";
+  };
+
+  # In order to pre-fix the plantuml.jar parameter with the argument
+  # -Dplantuml.include.path=..., we post-fix the java command using a wrapper.
+  # This way the plantuml derivation can remain unchanged.
+  plantumlWithExtraPath =
+    let
+      plantumlIncludePath = lib.concatStringsSep ":" [
+        c4-lib
+        sprites
+      ];
+      includeFlag = "-Dplantuml.include.path=${lib.escapeShellArg plantumlIncludePath}";
+      postFixedJre = runCommand "jre-postfixed" { nativeBuildInputs = [ makeWrapper ]; } ''
+        mkdir -p $out/bin
+
+        makeWrapper ${jre}/bin/java $out/bin/java \
+          --add-flags ${lib.escapeShellArg includeFlag}
+      '';
+    in
+    plantuml.override { jre = postFixedJre; };
+in
+
+stdenv.mkDerivation {
+  pname = "plantuml-c4";
+  version = "2.8.0";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+
+    makeWrapper ${plantumlWithExtraPath}/bin/plantuml $out/bin/plantuml \
+      --add-flags "-DRELATIVE_INCLUDE=\"${c4-lib}\""
+
+    $out/bin/plantuml -help
+  '';
+
+  passthru.tests.example-c4-diagram =
+    runCommand "c4-plantuml-sample.png" { nativeBuildInputs = [ plantuml-c4 ]; }
+      ''
+        sed 's/https:.*\///' "${c4-lib}/samples/C4_Context Diagram Sample - enterprise.puml" > sample.puml
+        plantuml sample.puml -o $out
+
+        sed 's/!include ..\//!include /' ${sprites}/examples/complex-example.puml > sprites.puml
+        plantuml sprites.puml -o $out
+      '';
+
+  meta = with lib; {
+    description = "PlantUML bundled with C4-Plantuml and plantuml sprites library";
+    mainProgram = "plantuml";
+    homepage = "https://github.com/plantuml-stdlib/C4-PlantUML";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tfc ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/plantuml/plantuml-c4.nix b/pkgs/tools/misc/plantuml/plantuml-c4.nix
deleted file mode 100644
index 77cfa82e894f..000000000000
--- a/pkgs/tools/misc/plantuml/plantuml-c4.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib, stdenv, makeWrapper, fetchzip, runCommand, plantuml, plantuml-c4, jre }:
-
-# The C4-PlantUML docs say that it suffices to run plantuml with the
-# -DRELATIVE_INCLUDE="..." arg to make plantuml find the C4 templates
-# when included like "!include C4_Container.puml".
-# Unfortunately, this is not sufficient in practise, when the path is not ".".
-# What helps is setting -Dplantuml.include.path="..." *before* the jar
-# parameter.
-# The -DRELATIVE_INCLUDE param then *still* needs to be set (*after* the jar
-# argument), because the C4 template vars check for existence of this variable
-# and if it is not set, reference paths in the internet.
-
-let
-  c4-lib = fetchzip {
-    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.8.0.zip";
-    hash = "sha256-pGtTFg7HcAFYPrjd+CAaxS4C6Cqaj94aq45v3NpiAxM=";
-  };
-
-  sprites = fetchzip {
-    url = "https://github.com/tupadr3/plantuml-icon-font-sprites/archive/fa3f885dbd45c9cd0cdf6c0e5e4fb51ec8b76582.zip";
-    hash = "sha256-lt9+NNMIaZSkKNsGyHoqXUCTlKmZFGfNYYGjer6X0Xc=";
-  };
-
-  # In order to pre-fix the plantuml.jar parameter with the argument
-  # -Dplantuml.include.path=..., we post-fix the java command using a wrapper.
-  # This way the plantuml derivation can remain unchanged.
-  plantumlWithExtraPath =
-    let
-      plantumlIncludePath = lib.concatStringsSep ":" [ c4-lib sprites ];
-      includeFlag = "-Dplantuml.include.path=${lib.escapeShellArg plantumlIncludePath}";
-      postFixedJre =
-        runCommand "jre-postfixed" { nativeBuildInputs = [ makeWrapper ]; } ''
-          mkdir -p $out/bin
-
-          makeWrapper ${jre}/bin/java $out/bin/java \
-            --add-flags ${lib.escapeShellArg includeFlag}
-        '';
-    in
-    plantuml.override { jre = postFixedJre; };
-in
-
-stdenv.mkDerivation rec {
-  pname = "plantuml-c4";
-  version = "2.8.0";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-
-    makeWrapper ${plantumlWithExtraPath}/bin/plantuml $out/bin/plantuml \
-      --add-flags "-DRELATIVE_INCLUDE=\"${c4-lib}\""
-
-    $out/bin/plantuml -help
-  '';
-
-  passthru.tests.example-c4-diagram =
-    runCommand "c4-plantuml-sample.png" { nativeBuildInputs = [ plantuml-c4 ]; } ''
-      sed 's/https:.*\///' "${c4-lib}/samples/C4_Context Diagram Sample - enterprise.puml" > sample.puml
-      plantuml sample.puml -o $out
-
-      sed 's/!include ..\//!include /' ${sprites}/examples/complex-example.puml > sprites.puml
-      plantuml sprites.puml -o $out
-    '';
-
-  meta = with lib; {
-    description = "PlantUML bundled with C4-Plantuml and plantuml sprites library";
-    mainProgram = "plantuml";
-    homepage = "https://github.com/plantuml-stdlib/C4-PlantUML";
-    license = licenses.mit;
-    maintainers = with maintainers; [ tfc ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b44299fa7223..316c342a9570 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11321,8 +11321,6 @@ with pkgs;
 
   plantuml = callPackage ../tools/misc/plantuml { };
 
-  plantuml-c4 = callPackage ../tools/misc/plantuml/plantuml-c4.nix { };
-
   plantuml-server = callPackage ../tools/misc/plantuml-server { };
 
   plan9port = darwin.apple_sdk_11_0.callPackage ../tools/system/plan9port {

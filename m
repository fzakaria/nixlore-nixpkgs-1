From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] plantuml: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Sun, 22 Sep 2024 14:47:04 +0000
Message-ID: <343735.patch.3c083ed52f3a@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/3c083ed52f3abc6c7fb36613110e3d79cc7dc3b7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml/package.nix | 53 ++++++++++++++++++++++++++++
 pkgs/tools/misc/plantuml/default.nix | 48 -------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 53 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pl/plantuml/package.nix
 delete mode 100644 pkgs/tools/misc/plantuml/default.nix

diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
new file mode 100644
index 000000000000..958d8e4a78ab
--- /dev/null
+++ b/pkgs/by-name/pl/plantuml/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  graphviz,
+  jre,
+  makeBinaryWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plantuml";
+  version = "1.2024.5";
+
+  src = fetchurl {
+    url = "https://github.com/plantuml/plantuml/releases/download/v${finalAttrs.version}/plantuml-pdf-${finalAttrs.version}.jar";
+    hash = "sha256-YayIedHIIpecVF7BZSvBTp66Eb7He+l+1RCir5KuL28=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildCommand = ''
+    install -Dm644 $src $out/lib/plantuml.jar
+
+    mkdir -p $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/plantuml \
+      --argv0 plantuml \
+      --set GRAPHVIZ_DOT ${graphviz}/bin/dot \
+      --add-flags "-jar $out/lib/plantuml.jar"
+  '';
+
+  doInstallCheck = true;
+
+  postCheckInstall = ''
+    $out/bin/plantuml -help
+    $out/bin/plantuml -testdot
+  '';
+
+  meta = {
+    description = "Draw UML diagrams using a simple and human readable text description";
+    homepage = "https://plantuml.com/";
+    # "plantuml -license" says GPLv3 or later
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "plantuml";
+    maintainers = with lib.maintainers; [
+      bjornfor
+      Mogria
+    ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
diff --git a/pkgs/tools/misc/plantuml/default.nix b/pkgs/tools/misc/plantuml/default.nix
deleted file mode 100644
index 83476bd99573..000000000000
--- a/pkgs/tools/misc/plantuml/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, makeBinaryWrapper
-, jre
-, graphviz
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "plantuml";
-  version = "1.2024.5";
-
-  src = fetchurl {
-    url = "https://github.com/plantuml/plantuml/releases/download/v${finalAttrs.version}/plantuml-pdf-${finalAttrs.version}.jar";
-    hash = "sha256-YayIedHIIpecVF7BZSvBTp66Eb7He+l+1RCir5KuL28=";
-  };
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
-
-  buildCommand = ''
-    install -Dm644 $src $out/lib/plantuml.jar
-
-    mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/plantuml \
-      --argv0 plantuml \
-      --set GRAPHVIZ_DOT ${graphviz}/bin/dot \
-      --add-flags "-jar $out/lib/plantuml.jar"
-  '';
-
-  doInstallCheck = true;
-  postCheckInstall = ''
-    $out/bin/plantuml -help
-    $out/bin/plantuml -testdot
-  '';
-
-  meta = {
-    description = "Draw UML diagrams using a simple and human readable text description";
-    homepage = "https://plantuml.com/";
-    # "plantuml -license" says GPLv3 or later
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "plantuml";
-    maintainers = with lib.maintainers; [ bjornfor Mogria ];
-    platforms = lib.platforms.unix;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 316c342a9570..1fcc190c508a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11319,8 +11319,6 @@ with pkgs;
 
   pk2cmd = callPackage ../tools/misc/pk2cmd { };
 
-  plantuml = callPackage ../tools/misc/plantuml { };
-
   plantuml-server = callPackage ../tools/misc/plantuml-server { };
 
   plan9port = darwin.apple_sdk_11_0.callPackage ../tools/system/plan9port {

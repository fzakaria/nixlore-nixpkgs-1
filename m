From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: 0.22.0 -> 1.0.0, build from source
Date: Sat, 22 Feb 2025 19:21:12 +0000
Message-ID: <384316.patch.abe999871148@nixpkgs.nixlore.dev>
In-Reply-To: <384316@nixpkgs.nixlore.dev>
References: <384316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384316/commits/abe999871148836ea6a29594d7b8daeca7be9624
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pe/peergos/package.nix | 92 ++++++++++++++++++++++-------
 1 file changed, 70 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index bff626692ea9..904dad57b84f 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -1,55 +1,103 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  ant,
+  jdk,
+  openjdk8-bootstrap,
   jre,
+  stripJavaArchivesHook,
   makeWrapper,
   nix-update-script,
 }:
 
+let
+  tweetnacl = stdenv.mkDerivation {
+    pname = "tweetnacl";
+    version = "0-unstable-12-02-2020";
+
+    src = fetchFromGitHub {
+      owner = "ianopolous";
+      repo = "tweetnacl-java";
+      rev = "6d1bde81ea63051750cda40422b62e478b85d2b0";
+      hash = "sha256-BDWzDpUBi4UuvxFwA9ton+RtHOzDcWql1ti+cdvhzks=";
+    };
+
+    postPatch = ''
+      substituteInPlace Makefile \
+        --replace-fail gcc cc
+    '';
+
+    makeFlags = [ "jni" ];
+
+    nativeBuildInputs = [
+      openjdk8-bootstrap # javah
+    ];
+
+    installPhase = ''
+      install -Dvm644 libtweetnacl.so $out/lib/libtweetnacl.so
+    '';
+  };
+in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "0.22.0";
-  src = fetchurl {
-    url = "https://github.com/Peergos/web-ui/releases/download/v${version}/Peergos.jar";
-    hash = "sha256-JjJBHL2wdAt+V9wAujvBIdAw/OAe89sHsYsv+cXEjTY=";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "Peergos";
+    repo = "web-ui";
+    rev = "v${version}";
+    hash = "sha256-TSvhp/9nneXGADiDPgGvA78emVcQG0UzHsFfVS9k7mo=";
+    fetchSubmodules = true;
   };
 
-  dontUnpack = true;
-  dontBuild = true;
+  nativeBuildInputs = [
+    ant
+    jdk
+    stripJavaArchivesHook
+    makeWrapper
+  ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  postPatch = ''
+    substituteInPlace build.xml \
+      --replace-fail '${"\${repository.version}"}' '${version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ant dist
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    install -D ${src} $out/share/java/peergos.jar
+    install -Dvm644 server/Peergos.jar $out/share/java/peergos.jar
+    install -Dvm644 ${tweetnacl}/lib/libtweetnacl.so $out/native-lib/libtweetnacl.so
+
+    # --chdir as peergos expects to find `libtweetnacl.so` in `native-lib/`
     makeWrapper ${lib.getExe jre} $out/bin/peergos \
-      --add-flags "-jar -Djava.library.path=native-lib $out/share/java/peergos.jar"
+      --chdir $out \
+      --add-flags "-Djava.library.path=native-lib -jar $out/share/java/peergos.jar"
 
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^(v[0-9.]+)$"
-    ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/Peergos/web-ui/releases/tag/v${version}";
-    description = "P2p, secure file storage, social network and application protocol";
+    description = "P2P, secure file storage, social network and application protocol";
     downloadPage = "https://github.com/Peergos/web-ui";
     homepage = "https://peergos.org/";
-    # peergos have agpt3 license, peergos-web-ui have gpl3, both are used
     license = [
-      lib.licenses.agpl3Only
-      lib.licenses.gpl3Only
+      lib.licenses.agpl3Only # server
+      lib.licenses.gpl3Only # web-ui
     ];
     mainProgram = "peergos";
-    maintainers = with lib.maintainers; [ raspher ];
+    maintainers = with lib.maintainers; [
+      raspher
+      christoph-heiss
+    ];
     platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
 }

From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectlibre: 1.9.3 -> 1.9.8, move to pkgs/by-name
Date: Thu, 08 May 2025 23:50:35 +0000
Message-ID: <405413.patch.56ddafb23c7e@nixpkgs.nixlore.dev>
In-Reply-To: <405413@nixpkgs.nixlore.dev>
References: <405413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405413/commits/56ddafb23c7e3c7d59c431fd78f7799bdd109ca9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/projectlibre/default.nix             | 79 -------------------
 pkgs/by-name/pr/projectlibre/package.nix      | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 79 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/misc/projectlibre/default.nix
 create mode 100644 pkgs/by-name/pr/projectlibre/package.nix

diff --git a/pkgs/applications/misc/projectlibre/default.nix b/pkgs/applications/misc/projectlibre/default.nix
deleted file mode 100644
index fbb25f30d41b..000000000000
--- a/pkgs/applications/misc/projectlibre/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  ant,
-  jdk,
-  stripJavaArchivesHook,
-  makeWrapper,
-  jre,
-  coreutils,
-  which,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "projectlibre";
-  version = "1.9.3";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/projectlibre/code";
-    rev = "20814e88dc83694f9fc6780c2550ca5c8a87aa16"; # version 1.9.3 was not tagged
-    hash = "sha256-yXgYyy3jWxYMXKsNCRWdO78gYRmjKpO9U5WWU6PtwMU=";
-  };
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    stripJavaArchivesHook
-    makeWrapper
-  ];
-
-  runtimeDeps = [
-    jre
-    coreutils
-    which
-  ];
-
-  env.JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
-
-  buildPhase = ''
-    runHook preBuild
-    ant -f projectlibre_build/build.xml
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/{projectlibre/samples,doc/projectlibre}
-
-    pushd projectlibre_build
-    cp -R dist/* $out/share/projectlibre
-    cp -R license $out/share/doc/projectlibre
-    cp -R resources/samples/* $out/share/projectlibre/samples
-    install -Dm644 resources/projectlibre.desktop -t $out/share/applications
-    install -Dm644 resources/projectlibre.png -t $out/share/pixmaps
-    install -Dm755 resources/projectlibre -t $out/bin
-    popd
-
-    substituteInPlace $out/bin/projectlibre \
-        --replace-fail "/usr/share/projectlibre" "$out/share/projectlibre"
-
-    wrapProgram $out/bin/projectlibre \
-        --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Project-Management Software similar to MS-Project";
-    homepage = "https://www.projectlibre.com/";
-    license = lib.licenses.cpal10;
-    mainProgram = "projectlibre";
-    maintainers = with lib.maintainers; [
-      Mogria
-      tomasajt
-    ];
-    platforms = jre.meta.platforms;
-  };
-})
diff --git a/pkgs/by-name/pr/projectlibre/package.nix b/pkgs/by-name/pr/projectlibre/package.nix
new file mode 100644
index 000000000000..b1fb70ed9e27
--- /dev/null
+++ b/pkgs/by-name/pr/projectlibre/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+
+  ant,
+  jdk,
+  makeWrapper,
+  stripJavaArchivesHook,
+
+  coreutils,
+  jre,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "projectlibre";
+  version = "1.9.8";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/projectlibre/code";
+    rev = "0530be227f4a10c5545cce8d3db20ac5a4d76a66"; # version 1.9.8 was not tagged
+    hash = "sha256-eGoPtHy1XfPLnJXNDOMcek4spNKkNyZdby0IsZFZfME=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  runtimeDeps = [
+    jre
+    coreutils
+    which
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant -f projectlibre_build/build.xml
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{projectlibre/samples,doc/projectlibre}
+
+    pushd projectlibre_build
+    cp -R dist/* $out/share/projectlibre
+    cp -R license $out/share/doc/projectlibre
+    cp -R resources/samples/* $out/share/projectlibre/samples
+    install -Dm644 resources/projectlibre.desktop -t $out/share/applications
+    install -Dm644 resources/projectlibre.png -t $out/share/pixmaps
+    install -Dm755 resources/projectlibre -t $out/bin
+    popd
+
+    substituteInPlace $out/bin/projectlibre \
+      --replace-fail "/usr/share/projectlibre" "$out/share/projectlibre"
+
+    wrapProgram $out/bin/projectlibre \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Project-Management Software similar to MS-Project";
+    homepage = "https://www.projectlibre.com/";
+    license = lib.licenses.cpal10;
+    mainProgram = "projectlibre";
+    maintainers = with lib.maintainers; [
+      Mogria
+      tomasajt
+    ];
+    platforms = jre.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98db1754b3cd..175947f82856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4259,11 +4259,6 @@ with pkgs;
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
 
-  projectlibre = callPackage ../applications/misc/projectlibre {
-    jre = jre8;
-    jdk = jdk8;
-  };
-
   projectm_3 = libsForQt5.callPackage ../applications/audio/projectm_3 { };
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };

From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundletool: moved to by-name
Date: Thu, 03 Oct 2024 12:40:01 +0000
Message-ID: <346159.patch.1eec2d3b0c42@nixpkgs.nixlore.dev>
In-Reply-To: <346159@nixpkgs.nixlore.dev>
References: <346159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346159/commits/1eec2d3b0c429714eb05ad847a5fd60576fc6eb5
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundletool/package.nix        | 38 +++++++++++++++++++
 pkgs/development/tools/bundletool/default.nix | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/bu/bundletool/package.nix
 delete mode 100644 pkgs/development/tools/bundletool/default.nix

diff --git a/pkgs/by-name/bu/bundletool/package.nix b/pkgs/by-name/bu/bundletool/package.nix
new file mode 100644
index 000000000000..da40101e5523
--- /dev/null
+++ b/pkgs/by-name/bu/bundletool/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  jre_headless,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bundletool";
+  version = "1.17.1";
+
+  src = fetchurl {
+    url = "https://github.com/google/bundletool/releases/download/${finalAttrs.version}/bundletool-all-${finalAttrs.version}.jar";
+    sha256 = "sha256-RYgerRM4iHLYLEJVsZVIi3/DPyysWpqXewr8XpI2dZI=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    makeWrapper ${jre_headless}/bin/java $out/bin/bundletool --add-flags "-jar $src"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command-line tool to manipulate Android App Bundles";
+    mainProgram = "bundletool";
+    homepage = "https://developer.android.com/studio/command-line/bundletool";
+    changelog = "https://github.com/google/bundletool/releases/tag/${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [ momeemt ];
+    platforms = jre_headless.meta.platforms;
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/development/tools/bundletool/default.nix b/pkgs/development/tools/bundletool/default.nix
deleted file mode 100644
index da40101e5523..000000000000
--- a/pkgs/development/tools/bundletool/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  makeBinaryWrapper,
-  jre_headless,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "bundletool";
-  version = "1.17.1";
-
-  src = fetchurl {
-    url = "https://github.com/google/bundletool/releases/download/${finalAttrs.version}/bundletool-all-${finalAttrs.version}.jar";
-    sha256 = "sha256-RYgerRM4iHLYLEJVsZVIi3/DPyysWpqXewr8XpI2dZI=";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-    makeWrapper ${jre_headless}/bin/java $out/bin/bundletool --add-flags "-jar $src"
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Command-line tool to manipulate Android App Bundles";
-    mainProgram = "bundletool";
-    homepage = "https://developer.android.com/studio/command-line/bundletool";
-    changelog = "https://github.com/google/bundletool/releases/tag/${finalAttrs.version}";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = with lib.maintainers; [ momeemt ];
-    platforms = jre_headless.meta.platforms;
-    license = lib.licenses.asl20;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..5d9c392c297f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4217,8 +4217,6 @@ with pkgs;
 
   buildtorrent = callPackage ../tools/misc/buildtorrent { };
 
-  bundletool = callPackage ../development/tools/bundletool { };
-
   bwm_ng = callPackage ../tools/networking/bwm-ng { };
 
   bwbasic = callPackage ../development/interpreters/bwbasic { };

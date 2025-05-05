From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] istat-menus: `istatmenus` -> `istat-menus`
Date: Mon, 05 May 2025 14:04:39 +0000
Message-ID: <404378.patch.204a5fd00c6d@nixpkgs.nixlore.dev>
In-Reply-To: <404378@nixpkgs.nixlore.dev>
References: <404378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404378/commits/204a5fd00c6db136b8f16a1d13c62eafd7cb6588
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/istat-menus/package.nix | 55 +++++++++++++++++++++++++
 pkgs/by-name/is/istatmenus/package.nix  | 55 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 56 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/is/istat-menus/package.nix
 delete mode 100644 pkgs/by-name/is/istatmenus/package.nix

diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix
new file mode 100644
index 000000000000..24d02ce9ea61
--- /dev/null
+++ b/pkgs/by-name/is/istat-menus/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  writeShellApplication,
+  curl,
+  common-updater-scripts,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "istat-menus";
+  version = "7.02.10";
+
+  src = fetchurl {
+    url = "https://cdn.istatmenus.app/files/istatmenus${lib.versions.major finalAttrs.version}/versions/iStatMenus${finalAttrs.version}.zip";
+    hash = "sha256-ckYIQsJ0QEsIpXRFo1xioSCOwEL06d0cJrATa1URMIQ=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -r *.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "istatmenus-update-script";
+    runtimeInputs = [
+      curl
+      common-updater-scripts
+    ];
+    text = ''
+      redirect_url="$(curl -s -L -f "https://download.bjango.com/istatmenus${lib.versions.major finalAttrs.version}/" -o /dev/null -w '%{url_effective}')"
+      version="''${redirect_url##*/}"; version="''${version#iStatMenus}"; version="''${version%.zip}"
+      update-source-version istat-menus "$version"
+    '';
+  });
+
+  meta = {
+    changelog = "https://bjango.com/mac/istatmenus/versionhistory/";
+    description = "iStat Menus is set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac";
+    homepage = "https://bjango.com/mac/istatmenus/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ donteatoreo ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/is/istatmenus/package.nix b/pkgs/by-name/is/istatmenus/package.nix
deleted file mode 100644
index a37a0c693ba8..000000000000
--- a/pkgs/by-name/is/istatmenus/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  writeShellApplication,
-  curl,
-  common-updater-scripts,
-  unzip,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "istatmenus";
-  version = "7.02.10";
-
-  src = fetchurl {
-    url = "https://cdn.istatmenus.app/files/istatmenus${lib.versions.major finalAttrs.version}/versions/iStatMenus${finalAttrs.version}.zip";
-    hash = "sha256-ckYIQsJ0QEsIpXRFo1xioSCOwEL06d0cJrATa1URMIQ=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications"
-    cp -r *.app "$out/Applications"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "istatmenus-update-script";
-    runtimeInputs = [
-      curl
-      common-updater-scripts
-    ];
-    text = ''
-      redirect_url="$(curl -s -L -f "https://download.bjango.com/istatmenus${lib.versions.major finalAttrs.version}/" -o /dev/null -w '%{url_effective}')"
-      version="''${redirect_url##*/}"; version="''${version#iStatMenus}"; version="''${version%.zip}"
-      update-source-version istatmenus "$version" --file=./pkgs/by-name/is/istatmenus/package.nix
-    '';
-  });
-
-  meta = {
-    changelog = "https://bjango.com/mac/istatmenus/versionhistory/";
-    description = "iStat Menus is set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac";
-    homepage = "https://bjango.com/mac/istatmenus/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ donteatoreo ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a134f3e95f00..c217176b6bd1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -867,6 +867,7 @@ mapAliases {
   isl_0_11 = throw "isl_0_11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   isl_0_14 = throw "isl_0_14 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   isl_0_17 = throw "isl_0_17 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-11-20
+  istatmenus = throw "istatmenus has beend renamed to istat-menus"; # Added 2025-05-05
   iso-flags-png-320x420 = lib.warnOnInstantiate "iso-flags-png-320x420 has been renamed to iso-flags-png-320x240" iso-flags-png-320x240; # Added 2024-07-17
   itktcl = tclPackages.itktcl; # Added 2024-10-02
   iv = throw "iv has been removed as it was no longer required for neuron and broken"; # Added 2025-04-18

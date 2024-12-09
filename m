From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] istatmenus: init at 7.02.10
Date: Mon, 09 Dec 2024 00:51:07 +0000
Message-ID: <363424.patch.3567fba5b071@nixpkgs.nixlore.dev>
In-Reply-To: <363424@nixpkgs.nixlore.dev>
References: <363424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363424/commits/3567fba5b07189aaa6c0e39dc4ff9133192e6b5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37b61d4c473468e8831b9c779588da14390ef999)
---
 pkgs/by-name/is/istatmenus/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/is/istatmenus/package.nix

diff --git a/pkgs/by-name/is/istatmenus/package.nix b/pkgs/by-name/is/istatmenus/package.nix
new file mode 100644
index 000000000000..a37a0c693ba8
--- /dev/null
+++ b/pkgs/by-name/is/istatmenus/package.nix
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
+  pname = "istatmenus";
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
+      update-source-version istatmenus "$version" --file=./pkgs/by-name/is/istatmenus/package.nix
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

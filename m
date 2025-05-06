From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i4tools: init at 3.07.001
Date: Tue, 06 May 2025 23:16:43 +0000
Message-ID: <404785.patch.d567f7336a50@nixpkgs.nixlore.dev>
In-Reply-To: <404785@nixpkgs.nixlore.dev>
References: <404785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404785/commits/d567f7336a50e21222135ec495b41a66021cc10b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i4/i4tools/package.nix | 93 +++++++++++++++++++++++++++++
 pkgs/by-name/i4/i4tools/update.sh   | 25 ++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/i4/i4tools/package.nix
 create mode 100755 pkgs/by-name/i4/i4tools/update.sh

diff --git a/pkgs/by-name/i4/i4tools/package.nix b/pkgs/by-name/i4/i4tools/package.nix
new file mode 100644
index 000000000000..901af3328ddf
--- /dev/null
+++ b/pkgs/by-name/i4/i4tools/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rpmextract,
+  autoPatchelfHook,
+  makeWrapper,
+
+  p11-kit,
+  glibc,
+  libGL,
+  xorg,
+}:
+
+let
+  version = "3.07.001";
+  src = fetchurl {
+    # The URL is taken from update check API, which is updated by the updater script.
+    # The version number in this URL does not need to be interpolated string for this reason.
+    # It somehow is HTTP instead of HTTPS, but should not matter because of the hash check.
+    url = "http://d.updater.i4.cn/i4linux/deb/i4tools_v3.07.001.rpm";
+    hash = "sha256-OJiCsAc57ympqMJ+U53Q/sZ8/PmZUpTEQWGmo4u0jj0=";
+  };
+in
+stdenv.mkDerivation {
+  inherit version src;
+  pname = "i4tools";
+
+  nativeBuildInputs = [
+    rpmextract
+    autoPatchelfHook
+    makeWrapper
+    p11-kit
+  ];
+
+  sourceRoot = src.name;
+  unpackCmd = ''
+    mkdir $sourceRoot && pushd $sourceRoot
+    rpmextract $src
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    phome=$out/opt/i4Tools
+    cp -a opt/apps/cn.i4Tools $phome
+
+    mkdir -p $out/bin
+    makeWrapper $phome/run.sh $out/bin/i4Tools \
+      --suffix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath (
+          [
+            glibc
+            libGL
+          ]
+          ++ (with xorg; [
+            libX11
+            libXext
+          ])
+        )
+      }
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    ln -s $phome/resources/logo.svg $out/share/icons/hicolor/scalable/apps/i4Tools.svg
+    mkdir -p $out/share/pixmaps
+    ln -s $phome/resources/logo.png $out/share/pixmaps/i4Tools.png
+    mkdir -p $out/share/applications
+    cp opt/apps/cn.i4Tools/cn.i4Tools.desktop $out/share/applications/i4Tools.desktop
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    desktop=$out/share/applications/i4Tools.desktop
+    sed -i "/Version=.*/d" $desktop
+    sed -i "s|Exec=.*|Exec=i4Tools %u|" $desktop
+    sed -i "s|Icon=.*|Icon=i4Tools|" $desktop
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "iOS device management tool";
+    homepage = "https://www.i4.cn";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "i4Tools";
+  };
+}
diff --git a/pkgs/by-name/i4/i4tools/update.sh b/pkgs/by-name/i4/i4tools/update.sh
new file mode 100755
index 000000000000..bc66f75b5500
--- /dev/null
+++ b/pkgs/by-name/i4/i4tools/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -eu -o pipefail
+
+attr=i4tools
+currentVersion=$(nix-instantiate --eval --strict --attr $attr.version | tr -d '"')
+
+api() {
+    curl "https://app4.i4.cn/linuxUpdatelogJson.xhtml?type=0&pc_vs=$currentVersion"
+}
+
+info=$(api | jq -r '.[0]')
+version=$(echo "$info" | jq -r '.version')
+if [ "$version" = "null" ]; then
+    echo "Error: Unable to fetch the latest version from the API."
+    exit 1
+fi
+if [ "$version" = "$currentVersion" ]; then
+    echo "i4tools is already at the latest version: $version"
+    exit 0
+fi
+
+url=$(echo "$info" | jq -r '.urlRpm')
+update-source-version $attr $version "" $url

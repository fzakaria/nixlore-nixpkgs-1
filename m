From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] intel-oneapi-vtune: init at 2025.0.1
Date: Sat, 27 Apr 2024 03:47:55 +0000
Message-ID: <307132.patch.e85bff2164b9@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132/commits/e85bff2164b9e9058dff94c11cd93b73d3efb43b
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/in/intel-oneapi-vtune/package.nix | 142 ++++++++++++++++++
 pkgs/by-name/in/intel-oneapi-vtune/update.sh  |  42 ++++++
 2 files changed, 184 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-oneapi-vtune/package.nix
 create mode 100755 pkgs/by-name/in/intel-oneapi-vtune/update.sh

diff --git a/pkgs/by-name/in/intel-oneapi-vtune/package.nix b/pkgs/by-name/in/intel-oneapi-vtune/package.nix
new file mode 100644
index 000000000000..2de5be57e844
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-vtune/package.nix
@@ -0,0 +1,142 @@
+{
+  alsa-lib,
+  atk,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  elfutils,
+  expat,
+  fetchurl,
+  file-rename,
+  glib,
+  gtk3,
+  kmod,
+  lib,
+  libdrm,
+  libndctl,
+  libsafec,
+  libxcrypt-legacy,
+  libxkbcommon,
+  mesa,
+  ncurses5,
+  nspr,
+  nss,
+  opencl-clang,
+  p7zip,
+  pango,
+  stdenv,
+  systemd,
+  wrapGAppsHook3,
+  xorg,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionMajorMinor = lib.versions.majorMinor finalAttrs.version;
+  in
+  {
+    pname = "intel-oneapi-vtune";
+    version = "2025.0.1";
+
+    src = fetchurl {
+      url = "https://installer.repos.intel.com/oneapi/vtune/lin/intel.oneapi.lin.vtune,v=2025.0.1%2B14/cupPayload.cup";
+      sha256 = "1pzh0kx7wxwr48rbv7wfkpkixqxsaass3xkpwhvvkdm09v5fhm7h";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      file-rename
+      p7zip
+      wrapGAppsHook3
+    ];
+
+    buildInputs = [
+      alsa-lib
+      atk
+      cairo
+      cups
+      dbus
+      elfutils
+      expat
+      glib
+      gtk3
+      kmod
+      libdrm
+      libndctl
+      libsafec
+      libxcrypt-legacy
+      libxkbcommon
+      mesa
+      ncurses5
+      nspr
+      nss
+      opencl-clang
+      pango
+      stdenv.cc.cc.lib
+      xorg.libX11
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXrandr
+      xorg.libxcb
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      7za x $src _installdir/vtune/${versionMajorMinor}
+
+      # Fix percent-encoded filenames, e.g. "libstdc%2B%2B.so.6" -> "libstdc++.so.6"
+      find -depth -name '*%*' -execdir rename 's/%2B/+/g; s/%5B/[/g; s/%5D/]/g' {} \;
+
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt/intel/oneapi
+      mv _installdir/vtune $out/opt/intel/oneapi
+      ln -s $out/opt/intel/oneapi/vtune/{${versionMajorMinor},latest}
+
+      mkdir -p $out/bin
+      for bin in vtune vtune-backend vtune-gui; do
+        ln -s $out/opt/intel/oneapi/vtune/${versionMajorMinor}/bin64/$bin $out/bin/
+      done
+
+      mkdir -p $out/share/applications
+      cp $out/opt/intel/oneapi/vtune/${versionMajorMinor}/bin64/vtune-gui.desktop $out/share/applications/
+      sed -i $out/share/applications/vtune-gui.desktop -e "
+        s|^Exec=.*|Exec=vtune-gui|g;
+        s|^Icon=./|Icon=$out/opt/intel/oneapi/vtune/${versionMajorMinor}/bin64/|g;
+      "
+
+      runHook postInstall
+    '';
+
+    autoPatchelfIgnoreMissingDeps = [
+      "libffi.so.6" # Used in vendored python
+      "libgdbm.so.4" # Used in vendored python
+      "libgdbm_compat.so.4" # Used in vendored python
+      "libsycl.so.8" # Used in bin64/self_check_apps/matrix.dpcpp/matrix.dpcpp
+    ];
+
+    runtimeDependencies = [
+      systemd # for zygote (vtune-gui)
+    ];
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      changelog = "https://www.intel.com/content/www/us/en/developer/articles/release-notes/vtune-profiler-release-notes.html";
+      description = "Performance analysis tool for x86-based machines";
+      homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/vtune-profiler.html";
+      license = lib.licenses.unfree;
+      maintainers = [ lib.maintainers.xzfc ];
+      platforms = [ "x86_64-linux" ];
+    };
+  }
+)
diff --git a/pkgs/by-name/in/intel-oneapi-vtune/update.sh b/pkgs/by-name/in/intel-oneapi-vtune/update.sh
new file mode 100755
index 000000000000..5536c846f8e8
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-vtune/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -e
+
+# Check on https://www.intel.com/content/www/us/en/developer/tools/oneapi/vtune-profiler-download.html
+DOWNLOAD_ID=bef05a56-52f3-40ad-a91a-040a98316680
+
+INSTALLER_URL=$(
+    curl --silent "https://www.intel.com/libs/apps/intel/idz/productsinfo?downloadId=$DOWNLOAD_ID" |
+        jq -r '
+            .downloads.downloads.productVersionsBuilds[0].files[]
+            | select (.operatingSystem == "Linux" and .fileType == "Custom Package")
+            .url
+        ' |
+        uniq
+)
+echo "INSTALLER_URL=$INSTALLER_URL"
+[ "$INSTALLER_URL" ] || exit 1
+
+{
+    read -r CUP_URL
+    read -r VERSION
+} < <(
+    curl --silent "$INSTALLER_URL" |
+        sed '0,/^__CONTENT__$/d' |
+        tar -zx -O --wildcards './packages/intel.oneapi.lin.vtune,v=*/manifest.json' |
+        jq -r '
+            [(.payloads[] | select (.fileName == "cupPayload.cup") | .url),
+             (.version | split("+")[0])
+            ][]
+        '
+)
+echo "CUP_URL=$CUP_URL"
+echo "VERSION=$VERSION"
+[ "$CUP_URL" ] || exit 1
+[ "$VERSION" ] || exit 1
+
+CUP_HASH=$(nix-prefetch-url "$CUP_URL")
+echo "CUP_HASH=$CUP_HASH"
+
+update-source-version intel-oneapi-vtune "$VERSION" "$CUP_HASH" "$CUP_URL"

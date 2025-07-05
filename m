From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unityhub: move to pkgs/by-name
Date: Sat, 05 Jul 2025 20:10:38 +0000
Message-ID: <422785.patch.1d1c808e2851@nixpkgs.nixlore.dev>
In-Reply-To: <422785@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785/commits/1d1c808e2851e12d9e496e443d53aad81b3691b4
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix        | 163 ++++++++++++++++++++
 pkgs/by-name/un/unityhub/update.sh          |  13 ++
 pkgs/development/tools/unityhub/default.nix | 163 --------------------
 pkgs/development/tools/unityhub/update.sh   |  13 --
 pkgs/top-level/all-packages.nix             |   2 -
 5 files changed, 176 insertions(+), 178 deletions(-)
 create mode 100644 pkgs/by-name/un/unityhub/package.nix
 create mode 100755 pkgs/by-name/un/unityhub/update.sh
 delete mode 100644 pkgs/development/tools/unityhub/default.nix
 delete mode 100755 pkgs/development/tools/unityhub/update.sh

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
new file mode 100644
index 000000000000..d8ef79a9fbb9
--- /dev/null
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  makeWrapper,
+  buildFHSEnv,
+  extraPkgs ? pkgs: [ ],
+  extraLibs ? pkgs: [ ],
+}:
+
+stdenv.mkDerivation rec {
+  pname = "unityhub";
+  version = "3.12.1";
+
+  src = fetchurl {
+    url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/unityhub-amd64-${version}.deb";
+    sha256 = "sha256-Zpzl3H8cgVmPqpRAakL3m12OZ04Ddzpm+2krkuEkwrk=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  fhsEnv = buildFHSEnv {
+    pname = "${pname}-fhs-env";
+    inherit version;
+    runScript = "";
+
+    targetPkgs =
+      pkgs:
+      with pkgs;
+      [
+        # Unity Hub binary dependencies
+        xorg.libXrandr
+        xdg-utils
+
+        # GTK filepicker
+        gsettings-desktop-schemas
+        hicolor-icon-theme
+
+        # Bug Reporter dependencies
+        fontconfig
+        freetype
+        lsb-release
+      ]
+      ++ extraPkgs pkgs;
+
+    multiPkgs =
+      pkgs:
+      with pkgs;
+      [
+        # Unity Hub ldd dependencies
+        cups
+        gtk3
+        expat
+        libxkbcommon
+        lttng-ust_2_12
+        krb5
+        alsa-lib
+        nss
+        libdrm
+        libgbm
+        nspr
+        atk
+        dbus
+        at-spi2-core
+        pango
+        xorg.libXcomposite
+        xorg.libXext
+        xorg.libXdamage
+        xorg.libXfixes
+        xorg.libxcb
+        xorg.libxshmfence
+        xorg.libXScrnSaver
+        xorg.libXtst
+
+        # Unity Hub additional dependencies
+        libva
+        openssl
+        cairo
+        libnotify
+        libuuid
+        libsecret
+        udev
+        libappindicator
+        wayland
+        cpio
+        icu
+        libpulseaudio
+
+        # Unity Editor dependencies
+        libglvnd # provides ligbl
+        xorg.libX11
+        xorg.libXcursor
+        glib
+        gdk-pixbuf
+        libxml2
+        zlib
+        clang
+        git # for git-based packages in unity package manager
+
+        # Unity Editor 6000 specific dependencies
+        harfbuzz
+        vulkan-loader
+
+        # Unity Bug Reporter specific dependencies
+        xorg.libICE
+        xorg.libSM
+
+        # Fonts used by built-in and third party editor tools
+        corefonts
+        dejavu_fonts
+        liberation_ttf
+      ]
+      ++ extraLibs pkgs;
+  };
+
+  unpackCmd = "dpkg -x $curSrc src";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv opt/ usr/share/ $out
+
+    # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
+    # Which we don't need and overwrite with our own custom wrapper
+    makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/opt/unityhub/unityhub \
+      --add-flags $out/opt/unityhub/unityhub-bin \
+      --argv0 unityhub
+
+    # Link binary
+    mkdir -p $out/bin
+    ln -s $out/opt/unityhub/unityhub $out/bin/unityhub
+
+    # Replace absolute path in desktop file to correctly point to nix store
+    substituteInPlace $out/share/applications/unityhub.desktop \
+      --replace /opt/unityhub/unityhub $out/opt/unityhub/unityhub
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Official Unity3D app to download and manage Unity Projects and installations";
+    homepage = "https://unity.com/";
+    downloadPage = "https://unity.com/unity-hub";
+    changelog = "https://unity.com/unity-hub/release-notes";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      tesq0
+      huantian
+    ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/un/unityhub/update.sh b/pkgs/by-name/un/unityhub/update.sh
new file mode 100755
index 000000000000..6ff45fedcc39
--- /dev/null
+++ b/pkgs/by-name/un/unityhub/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+# set -euo pipefail
+
+new_version="$(curl https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/dists/stable/main/binary-amd64/Packages --silent | sed -nE "s/^Version: ([0-9]+\.[0-9]+\.[0-9]+)$/\1/p" | sort -V | tail -n 1)"
+old_version="$(sed -nE 's/^\s*version = "([0-9]+\.[0-9]+\.[0-9]+)";$/\1/p' ./package.nix)"
+
+if [[ "$new_version" == "$old_version" ]]; then
+    echo "Up to date"
+    exit 0
+fi
+
+update-source-version unityhub "$new_version"
diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
deleted file mode 100644
index d8ef79a9fbb9..000000000000
--- a/pkgs/development/tools/unityhub/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  makeWrapper,
-  buildFHSEnv,
-  extraPkgs ? pkgs: [ ],
-  extraLibs ? pkgs: [ ],
-}:
-
-stdenv.mkDerivation rec {
-  pname = "unityhub";
-  version = "3.12.1";
-
-  src = fetchurl {
-    url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/unityhub-amd64-${version}.deb";
-    sha256 = "sha256-Zpzl3H8cgVmPqpRAakL3m12OZ04Ddzpm+2krkuEkwrk=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-  ];
-
-  fhsEnv = buildFHSEnv {
-    pname = "${pname}-fhs-env";
-    inherit version;
-    runScript = "";
-
-    targetPkgs =
-      pkgs:
-      with pkgs;
-      [
-        # Unity Hub binary dependencies
-        xorg.libXrandr
-        xdg-utils
-
-        # GTK filepicker
-        gsettings-desktop-schemas
-        hicolor-icon-theme
-
-        # Bug Reporter dependencies
-        fontconfig
-        freetype
-        lsb-release
-      ]
-      ++ extraPkgs pkgs;
-
-    multiPkgs =
-      pkgs:
-      with pkgs;
-      [
-        # Unity Hub ldd dependencies
-        cups
-        gtk3
-        expat
-        libxkbcommon
-        lttng-ust_2_12
-        krb5
-        alsa-lib
-        nss
-        libdrm
-        libgbm
-        nspr
-        atk
-        dbus
-        at-spi2-core
-        pango
-        xorg.libXcomposite
-        xorg.libXext
-        xorg.libXdamage
-        xorg.libXfixes
-        xorg.libxcb
-        xorg.libxshmfence
-        xorg.libXScrnSaver
-        xorg.libXtst
-
-        # Unity Hub additional dependencies
-        libva
-        openssl
-        cairo
-        libnotify
-        libuuid
-        libsecret
-        udev
-        libappindicator
-        wayland
-        cpio
-        icu
-        libpulseaudio
-
-        # Unity Editor dependencies
-        libglvnd # provides ligbl
-        xorg.libX11
-        xorg.libXcursor
-        glib
-        gdk-pixbuf
-        libxml2
-        zlib
-        clang
-        git # for git-based packages in unity package manager
-
-        # Unity Editor 6000 specific dependencies
-        harfbuzz
-        vulkan-loader
-
-        # Unity Bug Reporter specific dependencies
-        xorg.libICE
-        xorg.libSM
-
-        # Fonts used by built-in and third party editor tools
-        corefonts
-        dejavu_fonts
-        liberation_ttf
-      ]
-      ++ extraLibs pkgs;
-  };
-
-  unpackCmd = "dpkg -x $curSrc src";
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    mv opt/ usr/share/ $out
-
-    # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
-    # Which we don't need and overwrite with our own custom wrapper
-    makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/opt/unityhub/unityhub \
-      --add-flags $out/opt/unityhub/unityhub-bin \
-      --argv0 unityhub
-
-    # Link binary
-    mkdir -p $out/bin
-    ln -s $out/opt/unityhub/unityhub $out/bin/unityhub
-
-    # Replace absolute path in desktop file to correctly point to nix store
-    substituteInPlace $out/share/applications/unityhub.desktop \
-      --replace /opt/unityhub/unityhub $out/opt/unityhub/unityhub
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Official Unity3D app to download and manage Unity Projects and installations";
-    homepage = "https://unity.com/";
-    downloadPage = "https://unity.com/unity-hub";
-    changelog = "https://unity.com/unity-hub/release-notes";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      tesq0
-      huantian
-    ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/development/tools/unityhub/update.sh b/pkgs/development/tools/unityhub/update.sh
deleted file mode 100755
index 646652aa6fc4..000000000000
--- a/pkgs/development/tools/unityhub/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-# set -euo pipefail
-
-new_version="$(curl https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/dists/stable/main/binary-amd64/Packages --silent | sed -nE "s/^Version: ([0-9]+\.[0-9]+\.[0-9]+)$/\1/p" | sort -V | tail -n 1)"
-old_version="$(sed -nE 's/^\s*version = "([0-9]+\.[0-9]+\.[0-9]+)";$/\1/p' ./default.nix)"
-
-if [[ "$new_version" == "$old_version" ]]; then
-    echo "Up to date"
-    exit 0
-fi
-
-update-source-version unityhub "$new_version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a159bbc614fb..3edbfa4246c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16192,8 +16192,6 @@ with pkgs;
 
   terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
 
-  unityhub = callPackage ../development/tools/unityhub { };
-
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
 
   vaultwarden-sqlite = vaultwarden;

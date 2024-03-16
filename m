From: "Ulysses Zhan" <ulysseszhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legends-of-equestria: init at 2024.05.01
Date: Sat, 16 Mar 2024 02:14:41 +0000
Message-ID: <296316.patch.add9b9454827@nixpkgs.nixlore.dev>
In-Reply-To: <296316@nixpkgs.nixlore.dev>
References: <296316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296316/commits/add9b9454827d1a342781d20454db920e0ed08fb
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../le/legends-of-equestria/package.nix       | 141 ++++++++++++++++++
 .../by-name/le/legends-of-equestria/update.sh |  17 +++
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/le/legends-of-equestria/package.nix
 create mode 100755 pkgs/by-name/le/legends-of-equestria/update.sh

diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
new file mode 100644
index 000000000000..32c87dd3cef9
--- /dev/null
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  megacmd,
+  unzip,
+  makeWrapper,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  libgcc,
+  dbus,
+  xorg_sys_opengl,
+  systemd,
+  libcap,
+  libdrm,
+  pulseaudio,
+  libsndfile,
+  flac,
+  libvorbis,
+  libopus,
+  mpg123,
+  lame,
+  libGL,
+  vulkan-loader,
+  libasyncns,
+  xorg,
+}:
+
+let
+  pname = "legends-of-equestria";
+  version = "2024.05.01";
+  description = "Free-to-play MMORPG";
+  runtimeDeps =
+    [
+      dbus.lib
+      xorg_sys_opengl
+      systemd
+      libcap.lib
+      libdrm
+      pulseaudio
+      libsndfile
+      flac
+      libvorbis
+      mpg123
+      lame.lib
+      libGL
+      vulkan-loader
+      libasyncns
+    ]
+    ++ (with xorg; [
+      libX11
+      libxcb
+      libXau
+      libXdmcp
+      libXext
+      libXcursor
+      libXrender
+      libXfixes
+      libXinerama
+      libXi
+      libXrandr
+      libXScrnSaver
+    ]);
+in
+stdenv.mkDerivation {
+  inherit pname version;
+  src =
+    runCommand "mega-loe"
+      {
+        inherit pname version;
+        nativeBuildInputs = [
+          megacmd
+          unzip
+        ];
+        url = "https://mega.nz/file/NjIwwJoK#MVi3C3FAcSQPd7FRpQc0CoStBG8jSFuPn0jD-pG3zY0";
+        outputHashAlgo = "sha256";
+        outputHash = "VXBtEB3G5MTrWn9OOvmCG3sDoasjbKkLJruhdQZa4SQ=";
+        outputHashMode = "recursive";
+      }
+      ''
+        export HOME=$(mktemp -d)
+        dest=$HOME/mega-loe
+        mkdir -p $dest
+        mega-get "$url" $dest
+        mkdir -p $out
+        unzip -d $out $dest/*.zip
+      '';
+
+  dontBuild = true;
+  buildInputs = [
+    libgcc
+  ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    loeHome=$out/lib/${pname}
+    mkdir -p $loeHome
+    cp -r LoE/* $loeHome
+
+    makeWrapper $loeHome/LoE.x86_64 $out/bin/LoE \
+      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}"
+
+    icon=$out/share/icons/hicolor/128x128/apps/legends-of-equestria.png
+    mkdir -p $(dirname $icon)
+    ln -s $loeHome/LoE_Data/Resources/UnityPlayer.png $icon
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "legends-of-equestria";
+      comment = description;
+      desktopName = "Legends of Equestria";
+      genericName = "Legends of Equestria";
+      exec = "LoE";
+      icon = "legends-of-equestria";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    inherit description;
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "LoE";
+    homepage = "https://www.legendsofequestria.com";
+    downloadPage = "https://www.legendsofequestria.com/downloads";
+  };
+
+}
diff --git a/pkgs/by-name/le/legends-of-equestria/update.sh b/pkgs/by-name/le/legends-of-equestria/update.sh
new file mode 100755
index 000000000000..7aef3fd0f488
--- /dev/null
+++ b/pkgs/by-name/le/legends-of-equestria/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -eu -o pipefail
+
+DOWNLOADS_PAGE_URL=https://www.legendsofequestria.com/downloads
+REGEX='href="(https.+)".+Linux.+v(([0-9]+\.)+[0-9]+)'
+
+if [[ $(curl -s $DOWNLOADS_PAGE_URL | grep -Fi Linux) =~ $REGEX ]]; then
+    url="${BASH_REMATCH[1]}"
+    version="${BASH_REMATCH[2]}"
+else
+    echo "cannot find the latest version"
+    exit 1
+fi
+
+update-source-version legends-of-equestria "$version" "" "$url"

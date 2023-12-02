From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-autoupdate: init at 1.2.30
Date: Sat, 02 Dec 2023 20:59:18 +0000
Message-ID: <271752.patch.55cb8998140b@nixpkgs.nixlore.dev>
In-Reply-To: <271752@nixpkgs.nixlore.dev>
References: <271752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271752/commits/55cb8998140b4c00de7d166684839cb17bee93ee
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-autoupdate/bootstrap.nix |  80 ++++++++++++
 pkgs/games/minecraft-autoupdate/default.nix   | 118 ++++++++++++++++++
 pkgs/games/minecraft-autoupdate/update.sh     |  12 ++
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 211 insertions(+)
 create mode 100644 pkgs/games/minecraft-autoupdate/bootstrap.nix
 create mode 100644 pkgs/games/minecraft-autoupdate/default.nix
 create mode 100755 pkgs/games/minecraft-autoupdate/update.sh

diff --git a/pkgs/games/minecraft-autoupdate/bootstrap.nix b/pkgs/games/minecraft-autoupdate/bootstrap.nix
new file mode 100644
index 000000000000..6c2dc2043c0c
--- /dev/null
+++ b/pkgs/games/minecraft-autoupdate/bootstrap.nix
@@ -0,0 +1,80 @@
+{ lib
+, stdenv
+, fetchurl
+, desktopItem
+, copyDesktopItems
+, makeWrapper
+, wrapGAppsHook
+, gobject-introspection
+, jre
+, libPath
+, envLibPath
+}:
+
+stdenv.mkDerivation rec {
+  pname = "minecraft-launcher";
+
+  # Version of the ado bootstrap launcher
+  # The version of the "core" package is separte
+  version = "1.2.30";
+
+  src = fetchurl {
+    # URL is found by using udpate script
+    url = "https://piston-data.mojang.com/v1/objects/bb5d7a5bd5476db2ce04f52b5c7a74ad8db455a7/minecraft-launcher";
+    sha256 = "sha256-yUzG4jtVI8JTCze0SmOAuFBGlegUTlVKkfMClr5ywnE=";
+  };
+
+  icon = fetchurl {
+    url = "https://launcher.mojang.com/download/minecraft-launcher.svg";
+    sha256 = "0w8z21ml79kblv20wh5lz037g130pxkgs8ll9s3bi94zn2pbrhim";
+  };
+
+  nativeBuildInputs = [ makeWrapper wrapGAppsHook copyDesktopItems gobject-introspection ];
+
+  sourceRoot = ".";
+
+  dontUnpack = true;
+  dontWrapGApps = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp ${src} $out/opt/minecraft-launcher
+    chmod +x $out/opt/minecraft-launcher
+
+    install -D $icon $out/share/icons/hicolor/symbolic/apps/minecraft-launcher.svg
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    patchelf \
+      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+      --set-rpath '$ORIGIN/'":${libPath}" \
+      $out/opt/minecraft-launcher
+  '';
+
+  postFixup = ''
+    # Do not create `GPUCache` in current directory
+    makeWrapper $out/opt/minecraft-launcher $out/bin/minecraft-launcher \
+      --prefix LD_LIBRARY_PATH : ${envLibPath} \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${lib.getBin jre} \
+      --chdir /tmp \
+      "''${gappsWrapperArgs[@]}"
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = with lib; {
+    description = "Official bootstrap launcher for Minecraft, a sandbox-building game";
+    homepage = "https://minecraft.net";
+    maintainers = with maintainers; [ jonringer ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/games/minecraft-autoupdate/default.nix b/pkgs/games/minecraft-autoupdate/default.nix
new file mode 100644
index 000000000000..cdefae486af0
--- /dev/null
+++ b/pkgs/games/minecraft-autoupdate/default.nix
@@ -0,0 +1,118 @@
+{ lib, stdenv
+, fetchurl
+, copyDesktopItems
+, makeDesktopItem
+, makeWrapper
+, wrapGAppsHook
+, writeShellScript
+, gobject-introspection
+, jre # old or modded versions of the game may require Java 8 (https://aur.archlinux.org/packages/minecraft-launcher/#pinned-674960)
+, pkgs
+, buildFHSEnv
+}:
+let
+  desktopItem = makeDesktopItem {
+    name = "minecraft-launcher";
+    exec = "minecraft-launcher";
+    icon = "minecraft-launcher";
+    comment = "Official launcher for Minecraft, a sandbox-building game";
+    desktopName = "Minecraft Launcher";
+    categories = [ "Game" ];
+  };
+
+  mkEnvLibs = pkgs: with pkgs; [
+    curl
+    libpulseaudio
+    systemd
+    alsa-lib # needed for narrator
+    flite # needed for narrator
+  ];
+
+  envLibPath = lib.makeLibraryPath (mkEnvLibs pkgs);
+
+  mkLibs = pkgs: with pkgs; ([
+    alsa-lib
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    libdrm
+    libglvnd
+    libsecret
+    pango
+    gtk3
+    gtk3-x11
+    mesa
+    nspr
+    nss
+    stdenv.cc.cc
+    zlib
+    libuuid
+  ] ++
+  (with xorg; [
+    libX11
+    libxcb
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libXScrnSaver
+  ]));
+
+  libPath = lib.makeLibraryPath (mkLibs pkgs);
+
+  bootstrap = import ./bootstrap.nix {
+    inherit lib stdenv makeWrapper wrapGAppsHook copyDesktopItems gobject-introspection
+      desktopItem jre fetchurl libPath envLibPath;
+  };
+
+  generic = {
+    name ? "minecraft-launcher"
+    , runScript ? "minecraft-launcher"
+  }: buildFHSEnv {
+    inherit name runScript;
+
+    multiArch = false;
+
+    targetPkgs = pkgs: (mkEnvLibs pkgs) ++ (mkLibs pkgs) ++ [ bootstrap ];
+
+    unshareIpc = false;
+    unsharePid = false;
+
+    meta = bootstrap.meta;
+
+    passthru = {
+      inherit bootstrap run;
+      updateScript = ./update.sh;
+    };
+
+  };
+
+  fhs = generic { };
+
+  run = generic {
+    name = "minecraft-run";
+    runScript = writeShellScript "minecraft-run" ''
+      run="$1"
+      if [ "$run" = "" ]; then
+        echo "Usage: minecraft-run command-to-run args..." >&2
+        exit 1
+      fi
+      shift
+
+      exec -- "$run" "$@"
+    '';
+  };
+in
+  fhs
+
diff --git a/pkgs/games/minecraft-autoupdate/update.sh b/pkgs/games/minecraft-autoupdate/update.sh
new file mode 100755
index 000000000000..23ada1dbd69f
--- /dev/null
+++ b/pkgs/games/minecraft-autoupdate/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -exu -o pipefail
+
+mainManifest=$(curl -s 'https://launchermeta.mojang.com/v1/products/launcher/6f083b80d5e6fabbc4236f81d0d8f8a350c665a9/linux.json')
+version=$(echo "$mainManifest" | jq -r '."launcher-core-ado"[0].version.name')
+launcherManifest=$(echo "$mainManifest" | jq -r '."launcher-bootstrap-ado"[0].manifest.url' | xargs curl -s )
+newSha=$(echo "$launcherManifest" | jq -r '.files."minecraft-launcher".downloads.raw.sha1')
+newURL=$(echo "$launcherManifest" | jq -r '.files."minecraft-launcher".downloads.raw.url')
+
+update-source-version minecraft-autoupdate.bootstrap "${version}" "${newSha}" "${newURL}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11769b120333..3ebbf91c01b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38048,6 +38048,7 @@ with pkgs;
   };
 
   minecraft = callPackage ../games/minecraft { };
+  minecraft-autoupdate = callPackage ../games/minecraft-autoupdate { };
 
   minecraft-server-hibernation = callPackage ../tools/games/minecraft/minecraft-server-hibernation { };
 

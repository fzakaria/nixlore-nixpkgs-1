From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vmware-horizon-client -> omnissa-horizon-client
Date: Thu, 24 Apr 2025 19:20:42 +0000
Message-ID: <401532.patch.960cbed163ff@nixpkgs.nixlore.dev>
In-Reply-To: <401532@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532/commits/960cbed163ff81ed2e98791f4ebf228f2c96a491
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VMware Horizon was sold to Omnissa in 2024, and has since been rebranded
as Omnissa Horizon.

Source: https://www.omnissa.com/insights/introducing-omnissa-the-former-vmware-end-user-computing-business/

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 doc/release-notes/rl-2511.section.md          |   2 +
 .../om/omnissa-horizon-client/package.nix     | 165 ++++++++++++++++++
 .../om/omnissa-horizon-client/update.sh       |  27 +++
 .../vm/vmware-horizon-client/package.nix      | 165 ------------------
 .../vm/vmware-horizon-client/update.sh        |  27 ---
 pkgs/top-level/aliases.nix                    |   1 +
 6 files changed, 195 insertions(+), 192 deletions(-)
 create mode 100644 pkgs/by-name/om/omnissa-horizon-client/package.nix
 create mode 100755 pkgs/by-name/om/omnissa-horizon-client/update.sh
 delete mode 100644 pkgs/by-name/vm/vmware-horizon-client/package.nix
 delete mode 100755 pkgs/by-name/vm/vmware-horizon-client/update.sh

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2e54b34da408..be0217132c9d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -37,6 +37,8 @@
 
 - `lima` package now only includes the guest agent for the host's architecture by default. If your guest VM's architecture differs from your Lima host's, you'll need to enable the `lima-additional-guestagents` package by setting `withAdditionalGuestAgents = true` when overriding lima with this input.
 
+- `vmware-horizon-client` was renamed to `omnissa-horizon-client`, following [VMware's sale of their end-user business to Omnissa](https://www.omnissa.com/insights/introducing-omnissa-the-former-vmware-end-user-computing-business/). The binary has been renamed from `vmware-view` to `horizon-client`.
+
 - `neovimUtils.makeNeovimConfig` now uses `customLuaRC` parameter instead of accepting `luaRcContent`. The old usage is deprecated but still works with a warning.
 
 - `telegram-desktop` packages now uses `Telegram` for its binary. The previous name was `telegram-desktop`. This is due to [an upstream decision](https://github.com/telegramdesktop/tdesktop/commit/56ff5808a3d766f892bc3c3305afb106b629ef6f) to make the name consistent with other platforms.
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
new file mode 100644
index 000000000000..1f33423397ef
--- /dev/null
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -0,0 +1,165 @@
+{
+  stdenv,
+  lib,
+  buildFHSEnv,
+  copyDesktopItems,
+  fetchurl,
+  gsettings-desktop-schemas,
+  makeDesktopItem,
+  makeWrapper,
+  opensc,
+  writeTextDir,
+  configText ? "",
+}:
+let
+  version = "2503";
+
+  sysArch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "x64"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  # The downloaded archive also contains ARM binaries, but these have not been tested.
+
+  # For USB support, ensure that /var/run/omnissa/<YOUR-UID>
+  # exists and is owned by you. Then run omnissa-usbarbitrator as root.
+
+  mainProgram = "horizon-client";
+
+  # This forces the default GTK theme (Adwaita) because Horizon is prone to
+  # UI usability issues when using non-default themes, such as Adwaita-dark.
+  wrapBinCommands = path: name: ''
+    makeWrapper "$out/${path}/${name}" "$out/bin/${name}_wrapper" \
+    --set GTK_THEME Adwaita \
+    --suffix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
+    --suffix LD_LIBRARY_PATH : "$out/lib/omnissa/horizon/crtbora:$out/lib/omnissa"
+  '';
+
+  omnissaHorizonClientFiles = stdenv.mkDerivation {
+    pname = "omnissa-horizon-files";
+    inherit version;
+    src = fetchurl {
+      url = "https://download3.omnissa.com/software/CART26FQ1_LIN_2503_TARBALL/Omnissa-Horizon-Client-Linux-2503-8.15.0-14256322247.tar.gz";
+      sha256 = "c7df084d717dc70ce53eadfbe5a9d0daa06931b640702a8355705fbd93e16bb4";
+    };
+    nativeBuildInputs = [ makeWrapper ];
+    installPhase = ''
+      mkdir ext
+      find ${sysArch} -type f -print0 | xargs -0n1 tar -Cext --strip-components=1 -xf
+
+      chmod -R u+w ext/usr/lib
+      mv ext/usr $out
+      cp -r ext/${sysArch}/include $out/
+      cp -r ext/${sysArch}/lib $out/
+
+      # Horizon includes a copy of libstdc++ which is loaded via $LD_LIBRARY_PATH
+      # when it cannot detect a new enough version already present on the system.
+      # The checks are distribution-specific and do not function correctly on NixOS.
+      # Deleting the bundled library is the simplest way to force it to use our version.
+      rm "$out/lib/omnissa/gcc/libstdc++.so.6"
+
+      # This opensc library is required to support smartcard authentication during the
+      # initial connection to Horizon.
+      mkdir $out/lib/omnissa/horizon/pkcs11
+      ln -s ${opensc}/lib/pkcs11/opensc-pkcs11.so $out/lib/omnissa/horizon/pkcs11/libopenscpkcs11.so
+
+      ${wrapBinCommands "bin" "horizon-client"}
+      ${wrapBinCommands "lib/omnissa/horizon/usb" "horizon-eucusbarbitrator"}
+    '';
+  };
+
+  omnissaFHSUserEnv =
+    pname:
+    buildFHSEnv {
+      inherit pname version;
+
+      runScript = "${omnissaHorizonClientFiles}/bin/${pname}_wrapper";
+
+      targetPkgs =
+        pkgs: with pkgs; [
+          at-spi2-atk
+          atk
+          cairo
+          dbus
+          file
+          fontconfig
+          freetype
+          gdk-pixbuf
+          glib
+          gtk2
+          gtk3-x11
+          harfbuzz
+          liberation_ttf
+          libjpeg
+          libpng
+          libpulseaudio
+          libtiff
+          libudev0-shim
+          libuuid
+          libv4l
+          libxml2
+          pango
+          pcsclite
+          pixman
+          udev
+          omnissaHorizonClientFiles
+          xorg.libX11
+          xorg.libXau
+          xorg.libXcursor
+          xorg.libXext
+          xorg.libXi
+          xorg.libXinerama
+          xorg.libxkbfile
+          xorg.libXrandr
+          xorg.libXrender
+          xorg.libXScrnSaver
+          xorg.libXtst
+          zlib
+
+          (writeTextDir "etc/omnissa/config" configText)
+        ];
+    };
+
+  desktopItem = makeDesktopItem {
+    name = "horizon-client";
+    desktopName = "Omnissa Horizon Client";
+    icon = "${omnissaHorizonClientFiles}/share/icons/horizon-client.png";
+    exec = "${omnissaFHSUserEnv mainProgram}/bin/${mainProgram} %u";
+    mimeTypes = [
+      "x-scheme-handler/horizon-client"
+      "x-scheme-handler/vmware-view"
+    ];
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "omnissa-horizon-client";
+  inherit version;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  desktopItems = [ desktopItem ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    ln -s ${omnissaFHSUserEnv "horizon-client"}/bin/horizon-client $out/bin/
+    ln -s ${omnissaFHSUserEnv "omnissa-usbarbitrator"}/bin/omnissa-usbarbitrator $out/bin/
+    runHook postInstall
+  '';
+
+  unwrapped = omnissaHorizonClientFiles;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    inherit mainProgram;
+    description = "Allows you to connect to your Omnissa Horizon virtual desktop";
+    homepage = "https://www.omnissa.com/products/horizon-8/";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ mhutter ];
+  };
+}
diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
new file mode 100755
index 000000000000..bbda0fc1592d
--- /dev/null
+++ b/pkgs/by-name/om/omnissa-horizon-client/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p curl -p jq -p common-updater-scripts -i bash
+set -e
+
+entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=omnissa_horizon_clients&version=8&dlgType=PRODUCT_BINARY'
+
+function getTarballMetaUrl {
+    curl "$entryPointURL" | jq -r '
+        .dlgEditionsLists | .[] | select(.name | contains("Client for Linux")) |
+        .dlgList | .[] | select(.name | contains("tarball version")) |
+        @uri "https://customerconnect.omnissa.com/channel/public/api/v1.0/dlg/details?locale=en_US&downloadGroup=\(.code)&productId=\(.productId)&rPId=\(.releasePackageId)"
+    '
+}
+
+meta="$( curl "$(getTarballMetaUrl)" | jq ".downloadFiles | .[]" )"
+
+ver="$( echo "$meta" | jq -r .version )"
+url="$( echo "$meta" | jq -r .thirdPartyDownloadUrl )"
+sum="$( echo "$meta" | jq -r .sha256checksum )"
+
+echo
+echo "version: $ver"
+echo "tar url: $url"
+echo " sha256: $sum"
+
+cd "$(dirname "$0")/../../../.."
+update-source-version omnissa-horizon-client.unwrapped "$ver" "$sum" "$url"
diff --git a/pkgs/by-name/vm/vmware-horizon-client/package.nix b/pkgs/by-name/vm/vmware-horizon-client/package.nix
deleted file mode 100644
index 591cd8857d02..000000000000
--- a/pkgs/by-name/vm/vmware-horizon-client/package.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildFHSEnv,
-  copyDesktopItems,
-  fetchurl,
-  gsettings-desktop-schemas,
-  makeDesktopItem,
-  makeWrapper,
-  opensc,
-  writeTextDir,
-  configText ? "",
-}:
-let
-  version = "2406";
-
-  sysArch =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      "x64"
-    else
-      throw "Unsupported system: ${stdenv.hostPlatform.system}";
-  # The downloaded archive also contains ARM binaries, but these have not been tested.
-
-  # For USB support, ensure that /var/run/vmware/<YOUR-UID>
-  # exists and is owned by you. Then run vmware-usbarbitrator as root.
-
-  mainProgram = "vmware-view";
-
-  # This forces the default GTK theme (Adwaita) because Horizon is prone to
-  # UI usability issues when using non-default themes, such as Adwaita-dark.
-  wrapBinCommands = path: name: ''
-    makeWrapper "$out/${path}/${name}" "$out/bin/${name}_wrapper" \
-    --set GTK_THEME Adwaita \
-    --suffix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
-    --suffix LD_LIBRARY_PATH : "$out/lib/vmware/view/crtbora:$out/lib/vmware"
-  '';
-
-  vmwareHorizonClientFiles = stdenv.mkDerivation {
-    pname = "vmware-horizon-files";
-    inherit version;
-    src = fetchurl {
-      url = "https://download3.omnissa.com/software/CART25FQ2_LIN_2406_TARBALL/VMware-Horizon-Client-Linux-2406-8.13.0-9995429239.tar.gz";
-      sha256 = "d6bae5cea83c418bf3a9cb884a7d8351d8499f1858a1ac282fd79dc0c64e83f6";
-    };
-    nativeBuildInputs = [ makeWrapper ];
-    installPhase = ''
-      mkdir ext
-      find ${sysArch} -type f -print0 | xargs -0n1 tar -Cext --strip-components=1 -xf
-
-      chmod -R u+w ext/usr/lib
-      mv ext/usr $out
-      cp -r ext/${sysArch}/include $out/
-      cp -r ext/${sysArch}/lib $out/
-
-      # Horizon includes a copy of libstdc++ which is loaded via $LD_LIBRARY_PATH
-      # when it cannot detect a new enough version already present on the system.
-      # The checks are distribution-specific and do not function correctly on NixOS.
-      # Deleting the bundled library is the simplest way to force it to use our version.
-      rm "$out/lib/vmware/gcc/libstdc++.so.6"
-
-      # This bundled version of libpng causes browser issues, and would prevent web-based sign-on.
-      rm "$out/lib/vmware/libpng16.so.16"
-
-      # This opensc library is required to support smartcard authentication during the
-      # initial connection to Horizon.
-      mkdir $out/lib/vmware/view/pkcs11
-      ln -s ${opensc}/lib/pkcs11/opensc-pkcs11.so $out/lib/vmware/view/pkcs11/libopenscpkcs11.so
-
-      ${wrapBinCommands "bin" "vmware-view"}
-      ${wrapBinCommands "lib/vmware/view/usb" "vmware-eucusbarbitrator"}
-    '';
-  };
-
-  vmwareFHSUserEnv =
-    pname:
-    buildFHSEnv {
-      inherit pname version;
-
-      runScript = "${vmwareHorizonClientFiles}/bin/${pname}_wrapper";
-
-      targetPkgs =
-        pkgs: with pkgs; [
-          at-spi2-atk
-          atk
-          cairo
-          dbus
-          file
-          fontconfig
-          freetype
-          gdk-pixbuf
-          glib
-          gtk2
-          gtk3-x11
-          harfbuzz
-          liberation_ttf
-          libjpeg
-          libpng
-          libpulseaudio
-          libtiff
-          libudev0-shim
-          libuuid
-          libv4l
-          libxml2
-          pango
-          pcsclite
-          pixman
-          udev
-          vmwareHorizonClientFiles
-          xorg.libX11
-          xorg.libXau
-          xorg.libXcursor
-          xorg.libXext
-          xorg.libXi
-          xorg.libXinerama
-          xorg.libxkbfile
-          xorg.libXrandr
-          xorg.libXrender
-          xorg.libXScrnSaver
-          xorg.libXtst
-          zlib
-
-          (writeTextDir "etc/vmware/config" configText)
-        ];
-    };
-
-  desktopItem = makeDesktopItem {
-    name = "vmware-view";
-    desktopName = "VMware Horizon Client";
-    icon = "${vmwareHorizonClientFiles}/share/icons/vmware-view.png";
-    exec = "${vmwareFHSUserEnv mainProgram}/bin/${mainProgram} %u";
-    mimeTypes = [ "x-scheme-handler/vmware-view" ];
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "vmware-horizon-client";
-  inherit version;
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ copyDesktopItems ];
-
-  desktopItems = [ desktopItem ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    ln -s ${vmwareFHSUserEnv "vmware-view"}/bin/vmware-view $out/bin/
-    ln -s ${vmwareFHSUserEnv "vmware-usbarbitrator"}/bin/vmware-usbarbitrator $out/bin/
-    runHook postInstall
-  '';
-
-  unwrapped = vmwareHorizonClientFiles;
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    inherit mainProgram;
-    description = "Allows you to connect to your VMware Horizon virtual desktop";
-    homepage = "https://www.vmware.com/go/viewclients";
-    license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/vm/vmware-horizon-client/update.sh b/pkgs/by-name/vm/vmware-horizon-client/update.sh
deleted file mode 100755
index cbac1ab73fa9..000000000000
--- a/pkgs/by-name/vm/vmware-horizon-client/update.sh
+++ /dev/null
@@ -1,27 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -p curl -p jq -p common-updater-scripts -i bash
-set -e
-
-entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=vmware_horizon_clients&version=horizon_8&dlgType=PRODUCT_BINARY'
-
-function getTarballMetaUrl {
-    curl "$entryPointURL" | jq -r '
-        .dlgEditionsLists | .[] | select(.name | contains("Client for Linux")) |
-        .dlgList | .[] | select(.name | contains("tarball version")) |
-        @uri "https://customerconnect.omnissa.com/channel/public/api/v1.0/dlg/details?locale=en_US&downloadGroup=\(.code)&productId=\(.productId)&rPId=\(.releasePackageId)"
-    '
-}
-
-meta="$( curl "$(getTarballMetaUrl)" | jq ".downloadFiles | .[]" )"
-
-ver="$( echo "$meta" | jq -r .version )"
-url="$( echo "$meta" | jq -r .thirdPartyDownloadUrl )"
-sum="$( echo "$meta" | jq -r .sha256checksum )"
-
-echo
-echo "version: $ver"
-echo "tar url: $url"
-echo " sha256: $sum"
-
-cd "$(dirname "$0")/../../../../.."
-update-source-version vmware-horizon-client.unwrapped "$ver" "$sum" "$url"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8c14298d4eb1..e64798179a25 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2108,6 +2108,7 @@ mapAliases {
   vistafonts-cht = vista-fonts-cht; # Added 2025-02-03
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
+  vmware-horizon-client = throw "'vmware-horizon-client' has been renamed to 'omnissa-horizon-client'"; # Added 2025-04-24
   vocal = throw "'vocal' has been archived upstream. Consider using 'gnome-podcasts' or 'kasts' instead."; # Added 2025-04-12
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04

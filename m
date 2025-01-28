From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omnissa-horizon-client: init at 2412.0.0
Date: Tue, 28 Jan 2025 13:16:09 +0000
Message-ID: <377554.patch.8b3fe878aa09@nixpkgs.nixlore.dev>
In-Reply-To: <377554@nixpkgs.nixlore.dev>
References: <377554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377554/commits/8b3fe878aa09b8066896d986097b7eb691de6a10
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebranding of vmware-horizon-client under new ownership.
Features seem to be generally the same however programs have been renamed.
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 .../om/omnissa-horizon-client/package.nix     | 164 ++++++++++++++++++
 .../om/omnissa-horizon-client/update.sh       |  30 ++++
 3 files changed, 196 insertions(+)
 create mode 100644 pkgs/by-name/om/omnissa-horizon-client/package.nix
 create mode 100644 pkgs/by-name/om/omnissa-horizon-client/update.sh

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 311d285a701d..3e137ac93d4a 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -416,6 +416,8 @@
 
 - [`services.mongodb.enableAuth`](#opt-services.mongodb.enableAuth) now uses the newer [mongosh](https://github.com/mongodb-js/mongosh) shell instead of the legacy shell to configure the initial superuser. You can configure the mongosh package to use through the [`services.mongodb.mongoshPackage`](#opt-services.mongodb.mongoshPackage) option.
 
+- `omnissa-horizon-client` has been added as the rebrand of `vmware-horizon-client`. Changes currently are just file renames but could be more substantial going forwards. `vmware-horizon-client` will remain for this release and it's eventual removal shall appear in future release notes.
+
 - The paperless module now has an option for regular automatic export of
   documents data using the integrated document exporter.
 
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
new file mode 100644
index 000000000000..f05bc5ea5419
--- /dev/null
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -0,0 +1,164 @@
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
+  version = "2412.0.0";
+
+  sysArch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "x64"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  # The downloaded archive also contains ARM binaries, but these have not been tested.
+
+  # For USB support, ensure that /var/run/omnissa/<YOUR-UID>
+  # exists and is owned by you. Then run horizon-usbarbitrator as root.
+
+  mainProgram = "horizon-view";
+
+  # This forces the default GTK theme (Adwaita) because Horizon is prone to
+  # UI usability issues when using non-default themes, such as Adwaita-dark.
+  wrapBinCommands = path: name: ''
+    makeWrapper "$out/${path}/${name}" "$out/bin/${name}_wrapper" \
+    --set GTK_THEME Adwaita \
+    --suffix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
+    --suffix LD_LIBRARY_PATH : "$out/lib/omnissa/view/crtbora:$out/lib/omnissa"
+  '';
+
+  omnissaHorizonClientFiles = stdenv.mkDerivation {
+    pname = "omnissa-horizon-files";
+    inherit version;
+    src = fetchurl {
+      url = "https://download3.omnissa.com/software/CART25FQ4_LIN_2412_TARBALL/Omnissa-Horizon-Client-Linux-2412-8.14.0-12437214089.tar.gz";
+      hash = "sha256-tgmPfZqHbvUfRoOmqUNZ+UNV5LhnzQuKXyEXsCCZPBE=";
+      # If you'd like to check this SRI hash against the sha256 checksum provided by omnissa run:
+      # `nix hash convert --from sri --to base16 --hash-algo sha256 "SRI-HASH-HERE"`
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
+    mimeTypes = [ "x-scheme-handler/horizon-client" ];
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
+    ln -s ${omnissaFHSUserEnv "horizon-eucusbarbitrator"}/bin/horizon-eucusbarbitrator $out/bin/
+    runHook postInstall
+  '';
+
+  unwrapped = omnissaHorizonClientFiles;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    inherit mainProgram;
+    description = "Allows you to connect to your Omnissa Horizon virtual desktop";
+    homepage = "https://www.omnissa.com/products/horizon-8/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
new file mode 100644
index 000000000000..3c04075d775c
--- /dev/null
+++ b/pkgs/by-name/om/omnissa-horizon-client/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix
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
+meta="$( curl "$(getTarballMetaUrl)" | jq ".downloadFiles[]" )"
+
+ver="$( echo "$meta" | jq -r .version )"
+url="$( echo "$meta" | jq -r .thirdPartyDownloadUrl )"
+sum="$( echo "$meta" | jq -r .sha256checksum )"
+sriHash="$(nix hash convert --hash-algo sha256 --to sri "$sum")"
+# nix hash convert --from sri --to base16 --hash-algo sha256 "SRI-HASH-HERE"
+
+echo
+echo "version: $ver"
+echo "tar url: $url"
+echo " sha256: $sum"
+echo "   hash: $sriHash"
+
+cd "$(dirname "$0")/../../../../.."
+update-source-version omnissa-horizon-client.unwrapped "$ver" "$sriHash" "$url"

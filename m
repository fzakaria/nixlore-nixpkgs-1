From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 17:49:49 +0000
Message-ID: <340829.patch.c718e0209958@nixpkgs.nixlore.dev>
In-Reply-To: <340829@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829/commits/c718e020995811af1357d08fa734326d4407b548
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mullvad-vpn/default.nix        | 172 ++++++------------
 .../mullvad-vpn/electron-builder.patch        |  83 +++++++++
 .../networking/mullvad-vpn/update.sh          |  36 ----
 3 files changed, 136 insertions(+), 155 deletions(-)
 create mode 100644 pkgs/applications/networking/mullvad-vpn/electron-builder.patch
 delete mode 100755 pkgs/applications/networking/mullvad-vpn/update.sh

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index 249960029771..8f19ba545046 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -1,145 +1,79 @@
-{ stdenv
-, lib
-, fetchurl
-, dpkg
-, alsa-lib
-, atk
-, cairo
-, cups
-, dbus
-, expat
-, fontconfig
-, freetype
-, gdk-pixbuf
-, glib
-, pango
-, nspr
-, nss
-, gtk3
-, mesa
-, libGL
-, wayland
-, xorg
-, autoPatchelfHook
-, systemd
-, libnotify
-, libappindicator
-, makeWrapper
-, coreutils
-, gnugrep
+{
+  lib,
+  buildNpmPackage,
+  substituteAll,
+  protobuf,
+  protoc-gen-js,
+  grpc-tools,
+  makeWrapper,
+  electron,
+  mullvad,
 }:
 
-let
-  deps = [
-    alsa-lib
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    pango
-    gtk3
-    libappindicator
-    libnotify
-    mesa
-    xorg.libX11
-    xorg.libXScrnSaver
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libxcb
-    xorg.libxshmfence
-    nspr
-    nss
-    systemd
+buildNpmPackage rec {
+  pname = "mullvad-vpn";
+  inherit (mullvad) src version;
+
+  patches = [
+    (substituteAll {
+      src = ./electron-builder.patch;
+      version = version;
+      electron_dist = electron.dist;
+      electron_version = electron.version;
+    })
   ];
 
-  version = "2024.4";
-
-  selectSystem = attrs: attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  platform = selectSystem {
-    x86_64-linux = "amd64";
-    aarch64-linux = "arm64";
-  };
-
-  hash = selectSystem {
-    x86_64-linux = "sha256-bsXlOzqGr37AZhEij68Fy2/3Lk50J7A3jHV0re5U6j0=";
-    aarch64-linux = "sha256-6OBCqOnSkXBntFGxXicPU7GSb9+a5WN4rYExgDa08/I=";
-  };
-in
+  postPatch = ''
+    cd gui
+  '';
 
-stdenv.mkDerivation {
-  pname = "mullvad-vpn";
-  inherit version;
+  npmDepsHash = "sha256-Cs4rTfLDtVJL5sK3poBVt7RRedsxkQguQ3wfIvwUeUA=";
 
-  src = fetchurl {
-    url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_${platform}.deb";
-    inherit hash;
-  };
+  npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
     makeWrapper
+    protoc-gen-js
   ];
 
-  buildInputs = deps;
-
-  dontBuild = true;
-  dontConfigure = true;
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    ELECTRON_OVERRIDE_DIST_PATH = electron.dist; # TODO: figure out why this is needed
+  };
 
-  unpackPhase = "dpkg-deb -x $src .";
+  postConfigure = ''
+    ln -s ${lib.getBin mullvad}/bin/* ../dist-assets/
+    ln -s ${lib.getExe' protobuf "protoc"} node_modules/grpc-tools/bin/protoc
+    ln -s ${lib.getExe' grpc-tools "grpc_node_plugin"} node_modules/grpc-tools/bin/grpc_node_plugin
+  '';
 
-  runtimeDependencies = [ (lib.getLib systemd) libGL libnotify libappindicator wayland ];
+  npmBuildScript = "pack:linux";
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/mullvad $out/bin
-
-    mv usr/share/* $out/share
-    mv usr/bin/* $out/bin
-    mv opt/Mullvad\ VPN/* $out/share/mullvad
-
-    ln -s $out/share/mullvad/mullvad-{gui,vpn} $out/bin/
-    ln -sf $out/share/mullvad/resources/mullvad-problem-report $out/bin/mullvad-problem-report
-
-    wrapProgram $out/bin/mullvad-vpn \
-      --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
-      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep ]}
+    mkdir -p $out/share/mullvadvpn-gui/
+    cp -r ../dist/*-unpacked/{locales,resources{,.pak}} $out/share/mullvadvpn-gui/
 
-    wrapProgram $out/bin/mullvad-daemon \
-        --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad/resources"
-
-    wrapProgram $out/bin/mullvad-gui \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
-
-    sed -i "s|Exec.*$|Exec=$out/bin/mullvad-vpn $U|" $out/share/applications/mullvad-vpn.desktop
+    makeWrapper ${lib.getExe electron} $out/bin/mullvadvpn-gui \
+        --add-flags $out/share/mullvadvpn-gui/resources/app.asar \
+        --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --inherit-argv0
 
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/mullvad/mullvadvpn-app";
     description = "Client for Mullvad VPN";
-    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.gpl3Only;
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-    maintainers = with maintainers; [ Br1ght0ne ymarkus ataraxiasjel ];
+    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    platforms = electron.meta.platforms;
+    maintainers = with lib.maintainers; [
+      Br1ght0ne
+      ymarkus
+      ataraxiasjel
+    ];
   };
-
 }
diff --git a/pkgs/applications/networking/mullvad-vpn/electron-builder.patch b/pkgs/applications/networking/mullvad-vpn/electron-builder.patch
new file mode 100644
index 000000000000..55c45b8a2446
--- /dev/null
+++ b/pkgs/applications/networking/mullvad-vpn/electron-builder.patch
@@ -0,0 +1,83 @@
+diff --git a/gui/tasks/distribution.js b/gui/tasks/distribution.js
+index 0bf9cc3..c93d34e 100644
+--- a/gui/tasks/distribution.js
++++ b/gui/tasks/distribution.js
+@@ -26,11 +26,15 @@ const config = {
+   productName: 'Mullvad VPN',
+   publish: null,
+   asar: true,
++  electronDist: "@electron_dist@",
++  electronVersion: "@electron_version@",
+   compression: noCompression ? 'store' : 'normal',
+   extraResources: [
+     { from: distAssets('ca.crt'), to: '.' },
+     { from: buildAssets('relays.json'), to: '.' },
+     { from: root('CHANGELOG.md'), to: '.' },
++    { from: distAssets('mullvad-daemon'), to: '.' },
++    { from: distAssets('mullvad-problem-report'), to: '.' },
+   ],
+ 
+   directories: {
+@@ -81,7 +85,7 @@ const config = {
+ 
+   mac: {
+     target: {
+-      target: 'pkg',
++      target: 'dir',
+       arch: getMacArch(),
+     },
+     singleArchFiles: 'node_modules/nseventmonitor/lib/binding/Release/**',
+@@ -94,19 +98,6 @@ const config = {
+       NSUserNotificationAlertStyle: 'banner',
+     },
+     extraResources: [
+-      { from: distAssets(path.join('${env.BINARIES_PATH}', 'mullvad')), to: '.' },
+-      { from: distAssets(path.join('${env.BINARIES_PATH}', 'mullvad-problem-report')), to: '.' },
+-      { from: distAssets(path.join('${env.BINARIES_PATH}', 'mullvad-daemon')), to: '.' },
+-      { from: distAssets(path.join('${env.BINARIES_PATH}', 'mullvad-setup')), to: '.' },
+-      {
+-        from: distAssets(path.join('${env.BINARIES_PATH}', 'libtalpid_openvpn_plugin.dylib')),
+-        to: '.',
+-      },
+-      { from: distAssets(path.join('binaries', '${env.TARGET_TRIPLE}', 'openvpn')), to: '.' },
+-      { from: distAssets(path.join('binaries', '${env.TARGET_TRIPLE}', 'apisocks5')), to: '.' },
+-      { from: distAssets('uninstall_macos.sh'), to: './uninstall.sh' },
+-      { from: buildAssets('shell-completions/_mullvad'), to: '.' },
+-      { from: buildAssets('shell-completions/mullvad.fish'), to: '.' },
+     ],
+   },
+ 
+@@ -160,11 +151,7 @@ const config = {
+   linux: {
+     target: [
+       {
+-        target: 'deb',
+-        arch: getLinuxTargetArch(),
+-      },
+-      {
+-        target: 'rpm',
++        target: 'dir',
+         arch: getLinuxTargetArch(),
+       },
+     ],
+@@ -173,12 +160,6 @@ const config = {
+     icon: distAssets('icon.icns'),
+     extraFiles: [{ from: distAssets('linux/mullvad-gui-launcher.sh'), to: '.' }],
+     extraResources: [
+-      { from: distAssets(path.join(getLinuxTargetSubdir(), 'mullvad-problem-report')), to: '.' },
+-      { from: distAssets(path.join(getLinuxTargetSubdir(), 'mullvad-setup')), to: '.' },
+-      { from: distAssets(path.join(getLinuxTargetSubdir(), 'libtalpid_openvpn_plugin.so')), to: '.' },
+-      { from: distAssets(path.join('linux', 'apparmor_mullvad')), to: '.' },
+-      { from: distAssets(path.join('binaries', '${env.TARGET_TRIPLE}', 'openvpn')), to: '.' },
+-      { from: distAssets(path.join('binaries', '${env.TARGET_TRIPLE}', 'apisocks5')), to: '.' },
+     ],
+   },
+ 
+@@ -441,6 +422,7 @@ function getLinuxVersion() {
+ // Returns the product version. The `args` argument is optional. Set it to `'semver'`
+ // to get the version in semver format.
+ function productVersion(extra_args) {
++  return "@version@";
+   const args = ['run', '-q', '--bin', 'mullvad-version', ...extra_args];
+   return execFileSync('cargo', args, { encoding: 'utf-8' }).trim();
+ }
diff --git a/pkgs/applications/networking/mullvad-vpn/update.sh b/pkgs/applications/networking/mullvad-vpn/update.sh
deleted file mode 100755
index 97a6e2a44845..000000000000
--- a/pkgs/applications/networking/mullvad-vpn/update.sh
+++ /dev/null
@@ -1,36 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/default.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
-  exit 1
-fi
-
-fetch_arch() {
-  VER="$1"; ARCH="$2"
-  URL="https://github.com/mullvad/mullvadvpn-app/releases/download/${VER}/MullvadVPN-${VER}_${ARCH}.deb"
-  nix-prefetch "{ stdenv, fetchzip }:
-stdenv.mkDerivation rec {
-  pname = \"mullvad-vpn\"; version = \"${VER}\";
-  src = fetchurl { url = \"$URL\"; };
-}
-"
-}
-
-replace_sha() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
-}
-
-MULLVAD_VER=$(curl -s https://api.mullvad.net/app/v1/releases/linux/2022.5 | jq -r '.latest_stable')
-
-MULLVAD_LINUX_X64_SHA256=$(fetch_arch "$MULLVAD_VER" "amd64")
-MULLVAD_LINUX_AARCH64_SHA256=$(fetch_arch "$MULLVAD_VER" "arm64")
-
-sed -i "s/version = \".*\"/version = \"$MULLVAD_VER\"/" "$NIX_DRV"
-
-replace_sha "x86_64-linux" "$MULLVAD_LINUX_X64_SHA256"
-replace_sha "aarch64-linux" "$MULLVAD_LINUX_AARCH64_SHA256"

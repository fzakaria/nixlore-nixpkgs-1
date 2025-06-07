From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mullvad-vpn: build from source, inherit mullvad version
Date: Sat, 07 Jun 2025 19:34:45 +0000
Message-ID: <414831.patch.52678fc9c157@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831/commits/52678fc9c157d6abcb3bfaab9e62d80bbbed2b89
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Jack Rosenberg <github@jackr.eu>
Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../0001-distribution-configuration.patch     |  51 ++++
 pkgs/by-name/mu/mullvad-vpn/package.nix       | 231 +++++++-----------
 pkgs/by-name/mu/mullvad-vpn/update.sh         |  31 ---
 3 files changed, 136 insertions(+), 177 deletions(-)
 create mode 100644 pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
 delete mode 100755 pkgs/by-name/mu/mullvad-vpn/update.sh

diff --git a/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch b/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
new file mode 100644
index 000000000000..4c900f783886
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad-vpn/0001-distribution-configuration.patch
@@ -0,0 +1,51 @@
+diff --git a/desktop/packages/mullvad-vpn/tasks/distribution.cjs b/desktop/packages/mullvad-vpn/tasks/distribution.cjs
+index 7b2bc36e08..ec027454a2 100644
+--- a/desktop/packages/mullvad-vpn/tasks/distribution.cjs
++++ b/desktop/packages/mullvad-vpn/tasks/distribution.cjs
+@@ -28,6 +28,7 @@ function newConfig() {
+     publish: null,
+     asar: true,
+     compression: noCompression ? 'store' : 'normal',
++    electronDist: '@electron-dist@',
+     extraResources: [
+       { from: distAssets('ca.crt'), to: '.' },
+       { from: distAssets('relays/relays.json'), to: '.' },
+@@ -180,11 +181,7 @@
+     linux: {
+       target: [
+         {
+-          target: 'deb',
+-          arch: getLinuxTargetArch(),
+-        },
+-        {
+-          target: 'rpm',
++          target: 'dir',
+           arch: getLinuxTargetArch(),
+         },
+       ],
+@@ -185,9 +181,6 @@ function newConfig() {
+       icon: distAssets('icon.icns'),
+       extraFiles: [{ from: distAssets('linux/mullvad-gui-launcher.sh'), to: '.' }],
+       extraResources: [
+-        { from: distAssets(path.join(getLinuxTargetSubdir(), 'mullvad-problem-report')), to: '.' },
+-        { from: distAssets(path.join(getLinuxTargetSubdir(), 'mullvad-setup')), to: '.' },
+-        { from: distAssets(path.join('linux', 'apparmor_mullvad')), to: '.' },
+       ],
+     },
+ 
+@@ -494,6 +487,7 @@ function getMacArch() {
+ // than a non-tilde version component
+ // https://docs.fedoraproject.org/en-US/packaging-guidelines/Versioning/#_complex_versioning
+ function getLinuxVersion() {
++  return "@version@";
+   const [version, ...prereleaseParts] = productVersion([]).split('-');
+   const [major, minor] = version.split('.');
+   const prerelease = prereleaseParts.join('-');
+@@ -509,6 +503,7 @@ function getLinuxVersion() {
+ // Returns the product version. The `args` argument is optional. Set it to `'semver'`
+ // to get the version in semver format.
+ function productVersion(extraArgs) {
++  return "@version@";
+   const args = ['run', '-q', '--bin', 'mullvad-version', ...extraArgs];
+   return execFileSync('cargo', args, { encoding: 'utf-8' }).trim();
+ }
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index c7115f9bfb27..78002cb4e443 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -1,188 +1,127 @@
 {
-  stdenv,
   lib,
-  fetchurl,
-  dpkg,
-  alsa-lib,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  pango,
-  nspr,
-  nss,
-  gtk3,
-  libgbm,
-  libGL,
-  wayland,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxshmfence,
-  libxcb,
-  autoPatchelfHook,
-  systemd,
-  libnotify,
-  libappindicator,
-  makeWrapper,
-  coreutils,
-  gnugrep,
-  iproute2,
-
+  buildNpmPackage,
+  mullvad,
+  nodejs_22,
+  replaceVars,
+  electron,
+  copyDesktopItems,
+  grpc-tools,
+  makeBinaryWrapper,
   versionCheckHook,
+  makeDesktopItem,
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
-    libgbm
-    libx11
-    libxscrnsaver
-    libxcomposite
-    libxcursor
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libxrender
-    libxtst
-    libxcb
-    libxshmfence
-    nspr
-    nss
-    systemd
-  ];
-
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  platform = selectSystem {
-    x86_64-linux = "amd64";
-    aarch64-linux = "arm64";
-  };
-
-  hash = selectSystem {
-    x86_64-linux = "sha256-OMbuc66AhwaIVgkiooUlttDazGLC5BCTiGPXA46TGso=";
-    aarch64-linux = "sha256-pEzb21CSPn/ZflzZGTSJI5Hz3Q+ERFILg8q7V89AN1Q=";
-  };
-in
-
-stdenv.mkDerivation (finalAttrs: {
+buildNpmPackage (finalAttrs: {
   pname = "mullvad-vpn";
-  version = "2026.3";
+  inherit (mullvad) src version;
+
+  nodejs = nodejs_22;
+  npmDepsHash = "sha256-DWLMf+fHCm3hqKt25vmoZ+uEL90/hEpQS+5k8sBFo/c=";
 
   __structuredAttrs = true;
   strictDeps = true;
+  enableParallelBuilding = true;
 
-  src = fetchurl {
-    url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${finalAttrs.version}/MullvadVPN-${finalAttrs.version}_${platform}.deb";
-    inherit hash;
-  };
+  patches = [
+    (replaceVars ./0001-distribution-configuration.patch {
+      inherit (finalAttrs) version;
+      electron-dist = electron.dist;
+    })
+  ];
 
   nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-    makeWrapper
+    copyDesktopItems
+    grpc-tools
+    makeBinaryWrapper
   ];
 
-  buildInputs = deps;
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  runtimeDependencies = [
-    (lib.getLib systemd)
-    iproute2
-    libGL
-    libnotify
-    libappindicator
-    wayland
+  buildInputs = [
+    electron
   ];
 
+  env.ELECTRON_OVERRIDE_DIST_PATH = electron.dist;
+
+  # We cannot use 'sourceRoot' as the build script needs access
+  # to 'desktop/../dist'.
   postPatch = ''
-    patchShebangs opt/Mullvad\ VPN/mullvad-vpn
+    cd desktop/
+  '';
+
+  # The npmConfigHook only patches executables from the main
+  # 'node_modules/' directory, but Mullvad uses a workspace.
+  postConfigure = ''
+    patchShebangs --build packages/mullvad-vpn/node_modules
+  '';
+
+  # Dependencies used by the main workspace.
+  preBuild = ''
+    npm -w windows-utils run build-typescript
+    npm -w nseventforwarder run build-typescript
   '';
 
+  npmWorkspace = "mullvad-vpn";
+  npmBuildScript = "pack:linux";
+
+  # Mullvad currently depends on iproute2 being available at runtime to
+  # set the userspace routing for certain obfuscation types.
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/mullvad $out/bin
+    mkdir -p $out/share/mullvad-vpn/
+    cp -r ../dist/*-unpacked/{locales,resources{,.pak}} $out/share/mullvad-vpn/
+    cp ../graphics/icon{-square.svg,.svg} $out/share/mullvad-vpn/resources/
 
-    mv usr/share/* $out/share
-    mv usr/bin/* $out/bin
-    mv opt/Mullvad\ VPN/* $out/share/mullvad
+    makeWrapper ${lib.getExe electron} $out/bin/mullvad-vpn \
+        --add-flags $out/share/mullvad-vpn/resources/app.asar \
+        --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --inherit-argv0
 
-    ln -s $out/share/mullvad/mullvad-{gui,vpn} $out/bin/
-    ln -sf $out/share/mullvad/resources/mullvad-problem-report $out/bin/mullvad-problem-report
-
-    wrapProgram $out/bin/mullvad-vpn \
-      --set MULLVAD_DISABLE_UPDATE_NOTIFICATION 1 \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          gnugrep
-        ]
-      }
+    runHook postInstall
+  '';
 
-    wrapProgram $out/bin/mullvad-daemon \
-        --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad/resources"
+  doCheck = true;
 
-    wrapProgram $out/bin/mullvad-gui \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
+  checkPhase = ''
+    runHook preCheck
 
-    sed -i "s|Exec.*$|Exec=$out/bin/mullvad-vpn $U|" $out/share/applications/mullvad-vpn.desktop
+    npm test
 
-    runHook postInstall
+    runHook postCheck
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mullvad-vpn";
+      categories = [ "Network" ];
+      comment = "Mullvad VPN client";
+      desktopName = "Mullvad VPN";
+      exec = "mullvad-vpn";
+      icon = "mullvad-vpn";
+      startupWMClass = "Mullvad VPN";
+      terminal = false;
+    })
+  ];
+
+  passthru.hasMullvadGUI = true;
 
   meta = {
-    homepage = "https://github.com/mullvad/mullvadvpn-app";
-    description = "Client for Mullvad VPN";
+    homepage = "https://mullvad.net/";
+    description = "Graphical user interface for Mullvad VPN";
+    longDescription = "**NOTE:** This package does not contain the Mullvad VPN Daemon. The actual VPN service is available on `pkgs.mullvad`, and it must be used in conjunction with this package.";
     changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${finalAttrs.version}/CHANGELOG.md";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3Only;
-    mainProgram = "mullvad-vpn";
-    platforms = lib.platforms.unix;
-    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
+    inherit (electron.meta) platforms;
     maintainers = with lib.maintainers; [
-      jackr
       airone01
+      jackr
       sigmasquadron
     ];
+    mainProgram = "mullvad-vpn";
   };
 })
diff --git a/pkgs/by-name/mu/mullvad-vpn/update.sh b/pkgs/by-name/mu/mullvad-vpn/update.sh
deleted file mode 100755
index 9a38d8465b63..000000000000
--- a/pkgs/by-name/mu/mullvad-vpn/update.sh
+++ /dev/null
@@ -1,31 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk jq nix-prefetch-scripts
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find package.nix in $ROOT"
-  exit 1
-fi
-
-fetch_arch() {
-  VER="$1"; ARCH="$2"
-  URL="https://github.com/mullvad/mullvadvpn-app/releases/download/${VER}/MullvadVPN-${VER}_${ARCH}.deb"
-  nix-prefetch-url --type sha256 "$URL" | xargs nix-hash --type sha256 --to-sri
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

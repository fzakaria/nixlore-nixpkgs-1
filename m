From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aws-workspaces: 2024.8.5191 repackage as FHS
Date: Mon, 07 Apr 2025 17:05:33 +0000
Message-ID: <396863.patch.3605a184adec@nixpkgs.nixlore.dev>
In-Reply-To: <396863@nixpkgs.nixlore.dev>
References: <396863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396863/commits/3605a184adecc3592d325e3b986fed02bcbc3b75
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-workspaces/package.nix    | 178 ++++--------------
 .../aw/aws-workspaces/workspacesclient.nix    |  72 +++++++
 2 files changed, 112 insertions(+), 138 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-workspaces/workspacesclient.nix

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index 3e373112f3ad..7de70180d089 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -1,51 +1,22 @@
 {
   stdenv,
   lib,
-  libpsl,
-  dpkg,
-  fetchurl,
-  autoPatchelfHook,
-  curl,
-  libkrb5,
-  lttng-ust,
-  libpulseaudio,
-  openssl,
-  icu70,
-  librsvg,
-  gdk-pixbuf,
-  libsoup_3,
-  glib-networking,
-  gsettings-desktop-schemas,
-  graphicsmagick_q16,
-  libva,
-  libusb1,
-  hiredis,
-  pcsclite,
-  jbigkit,
-  libvdpau,
-  libtiff,
-  ffmpeg_6,
-  lmdb,
-  protobufc,
-  zlib,
-  cairo,
-  fontconfig,
-  pango,
-  publicsuffixList ? (import <nixpkgs> { }).publicsuffix-list,
-  xorg,
-  libfido2,
+  callPackage,
+  writeShellApplication,
+  buildFHSEnv,
   webkitgtk_4_1,
-  copyDesktopItems,
-  wrapGAppsHook4,
-  atk,
-  fetchpatch,
-  glib,
-  sssd,
   gtk3,
-  writeShellApplication,
+  pango,
+  atk,
+  cairo,
+  gdk-pixbuf,
+  protobufc,
+  cyrus_sasl,
 }:
 
 let
+  workspacesclient = callPackage ./workspacesclient.nix { };
+
   # Source: https://github.com/jthomaschewski/pkgbuilds/pull/3
   # Credits to https://github.com/rwolfson
   custom_lsb_release = writeShellApplication {
@@ -64,109 +35,40 @@ let
       echo "Release: 22.04"
     '';
   };
-in
-stdenv.mkDerivation (finalAttrs: {
   pname = "aws-workspaces";
-  version = "2024.8.5191";
 
-  src = fetchurl {
-    urls = [
-      # Check new version at https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/Packages
-      "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/workspacesclient_${finalAttrs.version}_amd64.deb"
-      "https://d3nt0h4h6pmmc4.cloudfront.net/new_workspacesclient_jammy_amd64.deb"
+in
+buildFHSEnv {
+  inherit pname;
+  inherit (workspacesclient) version;
+
+  runScript = "${workspacesclient}/bin/workspacesclient";
+
+  includeClosures = true;
+
+  targetPkgs =
+    pkgs: with pkgs; [
+      workspacesclient
+      custom_lsb_release
+      webkitgtk_4_1
+      gtk3
+      pango
+      atk
+      cairo
+      gdk-pixbuf
+      protobufc
+      cyrus_sasl
     ];
-    hash = "sha256-BDxMycVgWciJZe8CtElXaWVnqYDQO5NmawK10GvP2+k=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    copyDesktopItems
-    wrapGAppsHook4
-    glib
-  ];
-
-  # Crashes at startup when stripping:
-  # "Failed to create CoreCLR, HRESULT: 0x80004005"
-  dontStrip = true;
 
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    atk
-    cairo
-    curl
-    jbigkit
-    ffmpeg_6.lib
-    gdk-pixbuf
-    glib
-    glib-networking
-    graphicsmagick_q16
-    gsettings-desktop-schemas
-    gtk3
-    hiredis
-    icu70
-    libfido2
-    libkrb5
-    libpulseaudio
-    librsvg
-    libsoup_3
-    libtiff
-    libusb1
-    libva
-    libpsl
-    libvdpau
-    lmdb
-    lttng-ust
-    openssl
-    pango
-    publicsuffixList
-    pcsclite
-    protobufc
-    sssd
-    webkitgtk_4_1
-    xorg.libxcb
-    zlib
+  extraBwrapArgs = [
+    # provide certificates where Debian-style OpenSSL can find them
+    "--symlink /etc/ssl/certs/ca-certificates.crt /etc/ssl/cert.pem"
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/libexec
-    cp -R usr/* $out/
-    mv $out/lib/x86_64-linux-gnu/workspacesclient/dcv $out/libexec/
-    rm -rf $out/opt
-
-    # We introduce a dependency on the source file so that it need not be redownloaded everytime
-    echo $src >> "$out/share/workspace_dependencies.pin"
-
-    # Remove the vendored-in libgio-2.0.so.0, so the system one is used
-    # The vendored-in version has libselinux.so.1 linked, which doesn't exist natively on NixOS
-    rm $out/libexec/dcv/libgio-2.0.so.0
-
-    glib-compile-schemas $out/share/glib-2.0/schemas/
-
-    mkdir -p $out/share/publicsuffix
-    cp ${publicsuffixList}/share/publicsuffix/public_suffix_list.dat $out/share/publicsuffix/
-
-    runHook postInstall
+  # expected executable doesn't match the name of this package
+  extraInstallCommands = ''
+    mv $out/bin/${pname} $out/bin/workspacesclient
   '';
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "$out/libexec/dcv":"${lib.makeBinPath [ custom_lsb_release ]}" \
-    )
-  '';
-
-  meta = {
-    description = "Client for Amazon WorkSpaces, a managed, secure Desktop-as-a-Service (DaaS) solution";
-    homepage = "https://clients.amazonworkspaces.com";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "workspacesclient";
-    maintainers = with lib.maintainers; [
-      mausch
-      dylanmtaylor
-    ];
-    platforms = [ "x86_64-linux" ]; # TODO Mac support
-  };
-})
+  meta = workspacesclient.meta;
+}
diff --git a/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
new file mode 100644
index 000000000000..b1234722ec64
--- /dev/null
+++ b/pkgs/by-name/aw/aws-workspaces/workspacesclient.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  makeWrapper,
+  glib-networking,
+}:
+
+let
+  dcv-path = "lib/x86_64-linux-gnu/workspacesclient/dcv";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "workspacesclient";
+  version = "2024.8.5191";
+
+  src = fetchurl {
+    urls = [
+      # Check new version at https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/Packages
+      "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/workspacesclient_${finalAttrs.version}_amd64.deb"
+      "https://d3nt0h4h6pmmc4.cloudfront.net/new_workspacesclient_jammy_amd64.deb"
+    ];
+    hash = "sha256-BDxMycVgWciJZe8CtElXaWVnqYDQO5NmawK10GvP2+k=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R usr/* $out/
+
+    # We introduce a dependency on the source file so that it need not be redownloaded everytime
+    echo $src >> "$out/share/workspace_dependencies.pin"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # provide network support
+    wrapProgram "$out/bin/workspacesclient" \
+      --set GIO_EXTRA_MODULES ${glib-networking}/lib/gio/modules \
+
+    # dcvclient does not setup the environment correctly.
+    # Instead wrap the binary directly the correct environment paths
+    mv $out/${dcv-path}/dcvclientbin $out/${dcv-path}/dcvclient
+    wrapProgram $out/${dcv-path}/dcvclient \
+      --suffix LD_LIBRARY_PATH : $out/${dcv-path} \
+      --suffix GIO_EXTRA_MODULES : ${dcv-path}/gio/modules \
+      --set DCV_SASL_PLUGIN_DIR $out/${dcv-path}/sasl2 \
+
+    # shrink the install by removing all vendored libraries which will be provided by Nixpkgs
+    find $out/${dcv-path} -name lib\* ! -name libdcv\* ! -name libgioopenssl\* | xargs rm
+  '';
+
+  meta = {
+    description = "Client for Amazon WorkSpaces, a managed, secure Desktop-as-a-Service (DaaS) solution";
+    homepage = "https://clients.amazonworkspaces.com";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "workspacesclient";
+    maintainers = with lib.maintainers; [
+      mausch
+      dylanmtaylor
+    ];
+    platforms = [ "x86_64-linux" ]; # TODO Mac support
+  };
+})

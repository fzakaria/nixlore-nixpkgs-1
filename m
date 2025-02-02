From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeda: init at 6.5.51
Date: Sun, 02 Feb 2025 17:12:34 +0000
Message-ID: <378880.patch.14a27bed85cc@nixpkgs.nixlore.dev>
In-Reply-To: <378880@nixpkgs.nixlore.dev>
References: <378880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378880/commits/14a27bed85cc4e261d203d4dded0dfe6aeafcace
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeda-std/package.nix | 110 ++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/ea/easyeda-std/package.nix

diff --git a/pkgs/by-name/ea/easyeda-std/package.nix b/pkgs/by-name/ea/easyeda-std/package.nix
new file mode 100644
index 000000000000..6221193ee4db
--- /dev/null
+++ b/pkgs/by-name/ea/easyeda-std/package.nix
@@ -0,0 +1,110 @@
+{
+  stdenv,
+  fetchzip,
+  alsa-lib,
+  nss,
+  libdrm,
+  mesa,
+  vulkan-loader,
+  glib,
+  nspr,
+  atk,
+  cups,
+  dbus,
+  gtk3,
+  pango,
+  cairo,
+  gdk-pixbuf,
+  xorg,
+  expat,
+  libxkbcommon,
+  gnome,
+  harfbuzzFull,
+  electron,
+  makeWrapper,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  patchelf,
+  udev,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "easyeda-std";
+  version = "6.5.51";
+
+  src = fetchzip {
+    url = "https://image.easyeda.com/files/easyeda-linux-x64-${finalAttrs.version}.zip";
+    sha256 = "sha256-GQEn+IXCbNdZDhQunPD7dR84veDHhj9tmAvYUQmlGyM=";
+    stripRoot = false;
+  };
+
+  propagatedBuildInputs = [ electron ];
+
+  buildInputs = [
+    alsa-lib
+    nss
+    libdrm
+    mesa
+    vulkan-loader
+    glib
+    nspr
+    atk
+    cups
+    dbus
+    gtk3
+    pango
+    cairo
+    gdk-pixbuf
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxcb
+    expat
+    libxkbcommon
+    gnome.gvfs
+    harfbuzzFull
+    udev
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+    patchelf
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/opt $out/share/applications/
+    cp -r $src/easyeda-linux-x64/ $out/opt/easyeda
+    chmod 755 $out/opt/easyeda/easyeda
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+      $out/opt/easyeda/easyeda
+
+    cp $out/opt/easyeda/EASYEDA.dkt $out/share/applications/EASYEDA.desktop
+    substituteInPlace $out/share/applications/EASYEDA.desktop \
+        --replace 'Exec=/opt/easyeda/easyeda %f' "Exec=easyeda %f"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/opt/easyeda/easyeda $out/bin/easyeda \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}:$out/opt/easyeda \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
+  '';
+
+  meta = {
+    description = "EasyEDA Std Edition";
+    homepage = "https://easyeda.com/";
+    changelog = "https://easyeda.com/page/update-record-v${lib.versions.majorMinor finalAttrs.version}";
+    mainProgram = "easyeda";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.shimun ];
+  };
+})

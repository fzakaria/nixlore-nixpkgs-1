From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zepp-simulator: init at 2.0.2
Date: Fri, 04 Oct 2024 09:24:18 +0000
Message-ID: <346379.patch.6791b9d24963@nixpkgs.nixlore.dev>
In-Reply-To: <346379@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379/commits/6791b9d2496311e7723871fff024fee4a99c999d
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zepp-simulator/0001-force_qemu_x11.patch  |  13 ++
 pkgs/by-name/ze/zepp-simulator/package.nix    | 176 ++++++++++++++++++
 2 files changed, 189 insertions(+)
 create mode 100644 pkgs/by-name/ze/zepp-simulator/0001-force_qemu_x11.patch
 create mode 100644 pkgs/by-name/ze/zepp-simulator/package.nix

diff --git a/pkgs/by-name/ze/zepp-simulator/0001-force_qemu_x11.patch b/pkgs/by-name/ze/zepp-simulator/0001-force_qemu_x11.patch
new file mode 100644
index 000000000000..f9bd47bf8514
--- /dev/null
+++ b/pkgs/by-name/ze/zepp-simulator/0001-force_qemu_x11.patch
@@ -0,0 +1,13 @@
+diff --git a/opt/simulator/resources/firmware/start_qemu.sh b/opt/simulator/resources/firmware/start_qemu.sh
+index cfdad8b..64fba99 100644
+--- a/opt/simulator/resources/firmware/start_qemu.sh
++++ b/opt/simulator/resources/firmware/start_qemu.sh
+@@ -75,6 +75,8 @@ fi
+ host_os=$(uname -s)
+ echo "Host OS type : \"$(uname -v)\"."
+ if [ "$host_os" = "Linux" ]; then
++    export GDK_BACKEND=x11
++
+     qemu_bin="qemu_linux/qemu-system-arm"
+     check_file_exists "$qemu_bin"
+
diff --git a/pkgs/by-name/ze/zepp-simulator/package.nix b/pkgs/by-name/ze/zepp-simulator/package.nix
new file mode 100644
index 000000000000..ee8dc262c87b
--- /dev/null
+++ b/pkgs/by-name/ze/zepp-simulator/package.nix
@@ -0,0 +1,176 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  copyDesktopItems,
+  autoPatchelfHook,
+
+  # Upstream is officialy built with Electron 18
+  # (but it works with latest Electron with minor changes, see HACK below)
+  electron,
+  asar,
+  dpkg,
+
+  # qemu deps
+  # (it's not possible to de-vendor the qemu binary since it relies on proprietary cpu extensions)
+  glib,
+  libgcc,
+  libcxx,
+  zlib,
+  libepoxy,
+  libpng,
+  libaio,
+  xorg,
+  libvterm,
+  vte,
+  gsasl,
+  gtk3,
+  cairo,
+  gdk-pixbuf,
+  numactl,
+  cyrus_sasl,
+  SDL2,
+  # aarch64-only?
+  dtc,
+  capstone_4,
+  libjpeg8,
+  mesa,
+  curlWithGnuTls,
+}:
+
+let
+  # CDN links for 2.0.2:
+  # MacOS: https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/ecb6ca54f4dc97a2f91e53358bbb532d.dmg
+  # Windows: https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/9db7ae1c60c26836a447a71a6fb25b3b.exe
+  # Linux ARM64: https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/02ec69e6a2f3b744d964fd7ba4f40fc3.deb
+  # Linux AMD64: https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/3e688d423cd0cd31a8a589b8325a309e.deb
+  srcs = {
+    x86_64-linux = {
+      url = "https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/3e688d423cd0cd31a8a589b8325a309e.deb";
+      sha256 = "sha256-ZHqaEL8FoSnRtuqGWpTyJka7D0dHtRADZthq8DG2k24=";
+    };
+    aarch64-linux = {
+      url = "https://upload-cdn.zepp.com/zepp-applet-and-wechat-applet/20240927/02ec69e6a2f3b744d964fd7ba4f40fc3.deb";
+      sha256 = "sha256-J5Y4wLiFOM9D2MIMiRyUtHIZ19rt65ktVCOMZQQwBCI=";
+    };
+  };
+
+in
+
+stdenv.mkDerivation {
+  pname = "zepp-simulator";
+  version = "2.0.2";
+
+  src = fetchurl srcs.${stdenv.hostPlatform.system};
+
+  patches = [
+    # Fix for qemu input grab not working with NIXOS_OZONE_WL=1
+    ./0001-force_qemu_x11.patch
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+    dpkg
+    asar
+  ];
+
+  buildInputs =
+    [
+      # QEMU deps (runtime):
+      glib
+      libgcc
+      libcxx
+      zlib
+      libepoxy
+      libpng
+      libaio
+      xorg.libX11
+      libvterm
+      vte
+      gsasl
+      numactl
+      cyrus_sasl
+      gtk3
+      cairo
+      gdk-pixbuf
+      SDL2
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+      libjpeg8
+      dtc
+      capstone_4
+      mesa
+      curlWithGnuTls
+    ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Create output file strucure
+    mkdir -p $out/{bin,opt,share}
+    cp -r opt/simulator $out/opt
+    cp -r usr/share/* $out/share
+
+    # Patch desktop file executable path
+    substituteInPlace $out/share/applications/simulator.desktop \
+      --replace-fail '/opt/simulator/simulator' 'simulator'
+
+    # Remove unnecessary files
+    rm -rf \
+      $out/usr/share/applications/simulator.desktop \
+      $out/opt/simulator/*.so \
+      $out/opt/simulator/libvulkan.so.1 \
+      $out/opt/simulator/swiftshader \
+      $out/opt/simulator/simulator \
+      $out/opt/simulator/resources/firmware/setup_for_linux.sh
+
+    # Use system electron
+    makeWrapper ${lib.getExe electron} $out/bin/simulator \
+      --add-flags "--no-sandbox" \
+      --add-flags $out/opt/simulator/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --set-default NODE_ENV production \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --set-default ELECTRON_DISABLE_SECURITY_WARNINGS 1 \
+      --inherit-argv0;
+
+    # HACK: disable sandbox introduced in Electron 20
+    asar extract $out/opt/simulator/resources/app.asar app_unpacked
+    rm $out/opt/simulator/resources/app.asar
+    sed -i \
+      's|contextIsolation: false,|contextIsolation: false, sandbox: false,|g' \
+      app_unpacked/build/electron/process/side-service.js
+    asar pack app_unpacked $out/opt/simulator/resources/app.asar
+    rm -rf app_unpacked
+
+    runHook postInstall
+  '';
+
+  # HACK: Replace libsasl2.so.ls with libsasl2.so.3
+  postFixup = ''
+    patchelf \
+      --replace-needed libsasl2.so.2 libsasl2.so.3 \
+      $out/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
+    chmod +x $out/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
+  '';
+
+  meta = {
+    description = "Zepp OS Simulator";
+    homepage = "https://developer.zepp.com/os/home";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # TODO Darwin
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ griffi-gh ];
+    mainProgram = "simulator";
+  };
+}

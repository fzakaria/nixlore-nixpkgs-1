From: "M. MAD" <m.mad.official@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Adding package for `slimjet`
Date: Sat, 26 Apr 2025 15:15:35 +0000
Message-ID: <402060.patch.1199ca4dc731@nixpkgs.nixlore.dev>
In-Reply-To: <402060@nixpkgs.nixlore.dev>
References: <402060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402060/commits/1199ca4dc731c8d73696113ab427fb522dda6db6
X-GitHub-Login: M-MAD-Official
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimjet/package.nix | 163 ++++++++++++++++++++++++++++
 1 file changed, 163 insertions(+)
 create mode 100644 pkgs/by-name/sl/slimjet/package.nix

diff --git a/pkgs/by-name/sl/slimjet/package.nix b/pkgs/by-name/sl/slimjet/package.nix
new file mode 100644
index 000000000000..3b01e9d6fd51
--- /dev/null
+++ b/pkgs/by-name/sl/slimjet/package.nix
@@ -0,0 +1,163 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  flac,
+  gnome2,
+  harfbuzzFull,
+  nss,
+  snappy,
+  xdg-utils,
+  xorg,
+  alsa-lib,
+  atk,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libX11,
+  libxcb,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libdrm,
+  libnotify,
+  libopus,
+  libpulseaudio,
+  libuuid,
+  libxshmfence,
+  mesa,
+  nspr,
+  pango,
+  systemd,
+  at-spi2-atk,
+  at-spi2-core,
+  libqt5pas,
+  qt6,
+  vivaldi-ffmpeg-codecs
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slimjet";
+  version = "45.0.3.0";
+  fullName = "flashpeak-slimjet";
+
+  suffix =
+    if stdenv.isx86_64 then
+      "amd64"
+    else if stdenv.isx86_32 then
+      "i386"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  src = fetchurl {
+    url = "http://www.slimjetbrowser.com/release/archive/${version}/slimjet_${suffix}.deb";
+    hash = "sha256-RtDN2NXONfjHbnMC4Mk9fAwA4xrmfq3H9D/eFuazklY=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    flac
+    harfbuzzFull
+    nss
+    snappy
+    xdg-utils
+    xorg.libxkbfile
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    curl
+    dbus
+    expat
+    fontconfig.lib
+    freetype
+    gdk-pixbuf
+    glib
+    gnome2.GConf
+    gtk3
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libdrm
+    libnotify
+    libopus
+    libuuid
+    libxcb
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+    libqt5pas
+    qt6.qtbase
+  ];
+
+  unpackPhase = ''
+    ar vx $src
+    tar -xvf data.tar.xz
+  '';
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp {usr/share,opt} $out/ -R
+    mkdir "$out/bin"
+    substituteInPlace "$out"/share/applications/*.desktop --replace-fail /usr/bin/ "$out"/bin/
+    substituteInPlace "$out"/share/menu/${pname}.menu --replace-fail /opt/ $out/opt/ --replace-fail /usr/ $out/usr/
+    substituteInPlace "$out"/share/gnome-control-center/default-apps/${pname}.xml --replace-fail /opt/ $out/opt/
+    ln -sf ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so "$out"/opt/${pname}/libffmpeg.so
+    for f in ${fullName} ${pname} ${pname}-sandbox; do
+      ln -sf "$out"/opt/${pname}/$f "$out"/bin/$f
+    done
+    runHook postInstall
+  '';
+
+  runtimeDependencies = map lib.getLib [
+    libpulseaudio
+    curl
+    systemd
+    vivaldi-ffmpeg-codecs
+  ] ++ buildInputs;
+
+  meta = with lib; {
+    description = "Flashpeak Slimjet; fastest web browser that automatically blocks ads";
+    homepage = "https://www.slimjet.com/";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ mmad ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}

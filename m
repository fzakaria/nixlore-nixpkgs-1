From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] todesk: init at 4.7.2.0
Date: Fri, 10 May 2024 01:50:51 +0000
Message-ID: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474/commits/0295652d91b30980e534251734b94d249643bec7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todesk/package.nix | 144 +++++++++++++++++++++++++++++
 1 file changed, 144 insertions(+)
 create mode 100644 pkgs/by-name/to/todesk/package.nix

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
new file mode 100644
index 000000000000..24f9ec992a41
--- /dev/null
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -0,0 +1,144 @@
+{
+  stdenv,
+  lib,
+  procps,
+  fetchurl,
+  dpkg,
+  writeShellScript,
+  buildFHSEnv,
+  nspr,
+  kmod,
+  systemdMinimal,
+  glib,
+  pulseaudio,
+  libXext,
+  libX11,
+  libXrandr,
+  glibc,
+  cairo,
+  libva,
+  libdrm,
+  coreutils,
+  libXi,
+  libGL,
+  bash,
+  libXcomposite,
+  libXdamage,
+  libXfixes,
+  libXtst,
+  nss,
+  libXxf86vm,
+  gtk3,
+  gdk-pixbuf,
+  pango,
+  libz,
+  libayatana-appindicator,
+}:
+
+let
+  version = "4.7.2.0";
+  todesk-unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "todesk-unwrapped";
+    version = version;
+    src = fetchurl {
+      url = "https://newdl.todesk.com/linux/todesk-v${finalAttrs.version}-amd64.deb";
+      hash = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
+      curlOptsList = [
+        "--user-agent"
+        "Mozilla/5.0"
+      ];
+    };
+    nativeBuildInputs = [ dpkg ];
+
+    unpackPhase = ''
+      runHook preUnpack
+      dpkg -x $src ./todesk-src
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/lib"
+      cp -r todesk-src/* "$out"
+      cp "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" "$out/opt/todesk/bin/libappindicator3.so.1"
+      mv "$out/opt/todesk/bin" "$out/bin"
+      cp "$out/bin/libmfx.so.1" "$out/lib"
+      cp "$out/bin/libglut.so.3" "$out/lib"
+      mkdir "$out/opt/todesk/config"
+      mkdir "$out/opt/todesk/bin"
+      mkdir -p "$out/share/applications"
+      mkdir "$out/share/icons"
+      runHook postInstall
+    '';
+
+  });
+
+in
+buildFHSEnv {
+  inherit version;
+  name = "todesk";
+  targetPkgs = pkgs: [
+    todesk-unwrapped
+    pulseaudio
+    nspr
+    kmod
+    libXi
+    systemdMinimal
+    glib
+    libz
+    bash
+    coreutils
+    libX11
+    libXext
+    libXrandr
+    glibc
+    libdrm
+    libGL
+    procps
+    cairo
+    libXcomposite
+    libXdamage
+    libXfixes
+    libXtst
+    nss
+    libXxf86vm
+    gtk3
+    gdk-pixbuf
+    pango
+    libva
+  ];
+  extraBwrapArgs = [
+    "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
+    "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
+    "--bind /var/lib/todesk /etc/todesk" # service write uuid here. Such a pain!
+  ]; # soft link doesn't work so that we should bind ourselves
+  runScript = writeShellScript "ToDesk.sh" ''
+    export LIBVA_DRIVER_NAME=iHD
+    export LIBVA_DRIVERS_PATH=${todesk-unwrapped}/bin
+    if [ "''${1}" = 'service' ]
+    then
+        /opt/todesk/bin/ToDesk_Service
+    else
+        /opt/todesk/bin/ToDesk
+    fi
+  ''; # a small script to choose what to exec
+  extraInstallCommands = ''
+    mkdir -p "$out/share/applications"
+    mkdir -p "$out/share/icons"
+    cp ${todesk-unwrapped}/usr/share/applications/todesk.desktop $out/share/applications
+    cp -rf ${todesk-unwrapped}/usr/share/icons/* $out/share/icons
+    substituteInPlace "$out/share/applications/todesk.desktop" \
+      --replace-fail '/opt/todesk/bin/ToDesk' "$out/bin/todesk desktop"
+    substituteInPlace "$out/share/applications/todesk.desktop" \
+      --replace-fail '/opt/todesk/bin' "${todesk-unwrapped}/lib"
+  '';
+  meta = {
+    description = "Remote Desktop Application";
+    homepage = "https://www.todesk.com/linux.html";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    mainProgram = "todesk";
+  };
+}

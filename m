From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windterm: init at 2.6.1
Date: Fri, 04 Oct 2024 08:06:58 +0000
Message-ID: <346369.patch.2adf6658c18f@nixpkgs.nixlore.dev>
In-Reply-To: <346369@nixpkgs.nixlore.dev>
References: <346369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346369/commits/2adf6658c18fc0e2c2b46a020c0d577625b1ab7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windterm/package.nix | 95 ++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/wi/windterm/package.nix

diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
new file mode 100644
index 000000000000..31e4d6e12155
--- /dev/null
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  fontconfig,
+  freetype,
+  libGL,
+  glib,
+  alsa-lib,
+  pulseaudio,
+  qt5,
+  xorg,
+  gtk3,
+  atk,
+  pango,
+  gdk-pixbuf,
+  cairo,
+  gst_all_1,
+  makeWrapper,
+  profiles ? {
+    path = "~";
+  },
+}:
+stdenv.mkDerivation rec {
+  pname = "windterm";
+  version = "2.6.1";
+
+  src = fetchurl {
+    url = "https://github.com/kingToolbox/WindTerm/releases/download/2.6.0/WindTerm_${version}_Linux_Portable_x86_64.tar.gz";
+    hash = "sha256-JwTsfUkESl2vUx48TanKYAOVWw6q4xGY+i0PrN9GfpA=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    qt5.wrapQtAppsHook
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libGL
+    glib
+    alsa-lib
+    pulseaudio
+    gst_all_1.gst-plugins-base
+    xorg.libXtst
+    gtk3
+    atk
+    pango
+    gdk-pixbuf
+    cairo
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./* $out/
+    find $out -type d -exec chmod 755 {} \;
+    find $out -type f -exec chmod 644 {} \;
+    find $out -type f -executable -exec chmod 755 {} \;
+    chmod 755 $out/WindTerm
+    mkdir -p $out/bin/ $out/share/applications/ $out/share/pixmaps/ $out/share/licenses/${pname}/
+    cat > $out/profiles.config <<EOF
+    ${builtins.toJSON profiles}
+    EOF
+    mv $out/license.txt $out/share/licenses/${pname}/license.txt
+    mv $out/windterm.desktop $out/share/applications/windterm.desktop
+    mv $out/windterm.png $out/share/pixmaps/windterm.png
+    substituteInPlace $out/share/applications/windterm.desktop \
+      --replace-fail "Exec=/usr/bin/windterm" "Exec=windterm"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeWrapper $out/WindTerm $out/bin/windterm \
+      --prefix QT_PLUGIN_PATH : "$out/lib"
+  '';
+
+  meta = {
+    description = "Professional cross-platform SSH/Sftp/Shell/Telnet/Serial terminal";
+    homepage = "https://github.com/kingToolbox/WindTerm";
+    mainProgram = "windterm";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = [ "x86_64-linux" ];
+  };
+}

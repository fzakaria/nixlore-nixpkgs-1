From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deezer-enhanced: init at 1.3.0
Date: Sat, 12 Jul 2025 21:45:33 +0000
Message-ID: <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
In-Reply-To: <424686@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686/commits/5b0ee73c31b024b285e06a9e02e13104837c1dbc
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deezer-enhanced/package.nix | 129 ++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/de/deezer-enhanced/package.nix

diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
new file mode 100644
index 000000000000..d5d581facd37
--- /dev/null
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -0,0 +1,129 @@
+{
+  ### Tools
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  autoPatchelfHook,
+  dpkg,
+  gnutar,
+
+  ### Libs
+  xorg,
+  libxkbcommon,
+  glib,
+  nss,
+  dbus,
+  at-spi2-atk,
+  cups,
+  gtk3,
+  pango,
+  cairo,
+  expat,
+  systemdLibs,
+  alsa-lib,
+  nwjs,
+  libGL,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "deezer-enhanced";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/duzda/deezer-enhanced/releases/download/v${version}/deezer-enhanced_${version}_amd64.deb";
+    hash = "sha256-zHgrLzPByAPww0aSEDETsddX71O/GU80AZH729YjQQ0=";
+  };
+
+  nativeBuildInputs = [
+    ### To unpack deezer-enhanced
+    dpkg
+    gnutar
+
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+
+    ### Xorg libs
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxcb
+
+    ### Systemd libs
+    systemdLibs
+    dbus
+
+    ### Other libs
+    libxkbcommon
+    nss
+    glib
+    at-spi2-atk
+    cups
+    gtk3
+    libGL
+    nwjs # For libffmpeg.so
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg-deb --fsys-tarfile $src | tar --no-same-owner --no-same-permissions -xvf -
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ### Create directory and copy files
+    mkdir -p $out
+    mv usr/* $out
+
+    ### Wrap deezer-enhanced to include all libraries in the environment
+    wrapProgram $out/bin/${pname} \
+      --set LD_LIBRARY_PATH ${
+        lib.makeLibraryPath [
+          ### Xorg libs
+          xorg.libX11
+          xorg.libXcomposite
+          xorg.libXdamage
+          xorg.libXext
+          xorg.libXfixes
+          xorg.libXrandr
+          xorg.libxcb
+
+          ### Systemd libs
+          systemdLibs
+          dbus
+
+          ### Other libs
+          libxkbcommon
+          nss
+          glib
+          at-spi2-atk
+          cups
+          gtk3
+          nwjs
+          libGL
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/duzda/deezer-enhanced";
+    changelog = "https://github.com/duzda/deezer-enhanced/releases/tag/v${version}";
+    description = "Unofficial application for Deezer with enhanced features";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "deezer-enhanced";
+    maintainers = with lib.maintainers; [ minegameYTB ];
+  };
+}

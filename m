From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scholaread: init at 1.1.31
Date: Fri, 10 Jan 2025 14:39:16 +0000
Message-ID: <372668.patch.afbc8ff891ea@nixpkgs.nixlore.dev>
In-Reply-To: <372668@nixpkgs.nixlore.dev>
References: <372668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372668/commits/afbc8ff891ea200ccf274355051bb6aa217cb4f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scholaread/package.nix | 104 +++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/sc/scholaread/package.nix

diff --git a/pkgs/by-name/sc/scholaread/package.nix b/pkgs/by-name/sc/scholaread/package.nix
new file mode 100644
index 000000000000..fd345c007936
--- /dev/null
+++ b/pkgs/by-name/sc/scholaread/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  xorg,
+  libxkbcommon,
+  glib,
+  gtk3,
+  gobject-introspection,
+  pango,
+  cairo,
+  at-spi2-atk,
+  dbus,
+  cups,
+  libdrm,
+  libgbm,
+  expat,
+  alsa-lib,
+  nss,
+  nspr,
+  vulkan-loader,
+  systemd,
+  libGL,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scholaread";
+  version = "1.1.31";
+
+  src = fetchurl {
+    url = "https://cdn.scholaread.cn/assets/pc-releases/${version}/cn/Scholaread-linux-amd64-${version}.deb";
+    hash = "sha256-5VYFUb1bK45fzyXul6Cw7T99zZOiglxylKu/YgyE7Rg=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    xorg.libX11
+    xorg.libXext
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxcb
+    libxkbcommon
+    glib
+    gtk3
+    gobject-introspection
+    pango
+    cairo
+    at-spi2-atk
+    (lib.getLib stdenv.cc.cc)
+    dbus
+    cups
+    libdrm
+    libgbm
+    expat
+    alsa-lib
+    nss
+    nspr
+    vulkan-loader
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/app
+    cp -r opt/Scholaread $out/app/scholaread
+    cp -r usr/share $out/share
+    substituteInPlace $out/share/applications/scholaread.desktop \
+      --replace-fail "/opt/Scholaread/" ""
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/app/scholaread/scholaread $out/bin/scholaread \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          systemd
+          (lib.getLib stdenv.cc.cc)
+          libGL
+        ]
+      }"
+  '';
+
+  meta = {
+    homepage = "https://www.scholaread.cn";
+    description = "Advanced academic literature reader enhanced with integrated AI features";
+    mainProgram = "scholaread";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ aucub ];
+  };
+}

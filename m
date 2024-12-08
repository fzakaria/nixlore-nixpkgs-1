From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qqsp: init at 1.9
Date: Sun, 08 Dec 2024 09:06:06 +0000
Message-ID: <363124.patch.408495b6ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <363124@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124/commits/408495b6ab9a31ab0b8858f367c210fe5626adbe
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nobody_alias_N  <165517462+Nobody-alias-N@users.noreply.github.com>
---
 pkgs/by-name/qq/qqsp/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/qq/qqsp/package.nix

diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
new file mode 100644
index 000000000000..b9f8b3a1ce59
--- /dev/null
+++ b/pkgs/by-name/qq/qqsp/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  adwaita-qt,
+  libadwaita,
+  adw-gtk3,
+  gst_all_1,
+  gnome-themes-extra,
+  librsvg,
+  qt5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qqsp";
+  version = "1.9";
+  src = fetchFromGitHub {
+    owner = "Sonnix1";
+    repo = "Qqsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eDgoa+/dcJ8Ti+YLHgKUKus0+zRrFEuJ19wUpbFpcBU=";
+  };
+  buildInputs = [
+    adwaita-qt
+    libadwaita
+    adw-gtk3
+    gnome-themes-extra
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    qt5.qtmultimedia
+    qt5.qtwebengine
+    qt5.qtbase
+  ];
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.qtbase
+    qt5.qtmultimedia
+    qt5.qtwebengine
+    qt5.wrapQtAppsHook
+    librsvg
+  ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+  installPhase = ''
+    install -D Qqsp $out/bin/Qqsp
+    install -D $src/icons/qsp-logo-vector.svg $out/icons/scalable/apps/qsp.svg
+    install -D $src/Qqsp.desktop $out/share/applications/Qqsp.desktop
+    install -D $src/qsp.mime $out/share/mime/packages/qsp.xml
+    for i in 16 24 32 48 64 96 128 256 512; do
+      mkdir -p $out/share/icons/''${i}x$i/apps
+      rsvg-convert -w $i -h $i -f png $src/icons/qsp-logo-vector.svg -o $out/share/icons/''${i}x$i/apps/qsp.png
+    done
+  '';
+  meta = {
+    description = "Qt Quest Soft Player";
+    license = lib.licenses.mit;
+    homepage = "https://gitlab.com/Sonnix1/Qqsp";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = "Qqsp";
+    maintainers = [ lib.maintainers.JohnMolotov ];
+  };
+})

From: "Erik" <asd@asd.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] init: The ft-labs fork of picom
Date: Wed, 31 Jul 2024 09:13:07 +0000
Message-ID: <331233.patch.ad47b35cf95a@nixpkgs.nixlore.dev>
In-Reply-To: <331233@nixpkgs.nixlore.dev>
References: <331233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331233/commits/ad47b35cf95ab1ecd54b674806b74b8e133f7930
X-GitHub-Login: erik-sundin-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-ftlabs/package.nix | 118 +++++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/pi/picom-ftlabs/package.nix

diff --git a/pkgs/by-name/pi/picom-ftlabs/package.nix b/pkgs/by-name/pi/picom-ftlabs/package.nix
new file mode 100644
index 000000000000..2d3ad4dcb737
--- /dev/null
+++ b/pkgs/by-name/pi/picom-ftlabs/package.nix
@@ -0,0 +1,118 @@
+{
+  asciidoc,
+  dbus,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  fetchFromGitHub,
+  lib,
+  libconfig,
+  libdrm,
+  libev,
+  libGL,
+  libepoxy,
+  libX11,
+  libxcb,
+  libxdg_basedir,
+  libXext,
+  libxml2,
+  libxslt,
+  makeWrapper,
+  meson,
+  ninja,
+  pcre2,
+  pixman,
+  pkg-config,
+  stdenv,
+  uthash,
+  xcbutil,
+  xcbutilimage,
+  xcbutilrenderutil,
+  xorgproto,
+  xwininfo,
+  withDebug ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "picom";
+  version = "11.2";
+
+  src = fetchFromGitHub {
+    owner = "FT-labs";
+    repo = "picom";
+    rev = "v${finalAttrs.version}";
+    hash = "";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    docbook_xml_dtd_45
+    docbook_xsl
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+    uthash
+  ];
+
+  buildInputs = [
+    dbus
+    libconfig
+    libdrm
+    libev
+    libGL
+    libepoxy
+    libX11
+    libxcb
+    libxdg_basedir
+    libXext
+    libxml2
+    libxslt
+    pcre2
+    pixman
+    xcbutil
+    xcbutilimage
+    xcbutilrenderutil
+    xorgproto
+  ];
+
+  # Use "debugoptimized" instead of "debug" so perhaps picom works better in
+  # normal usage too, not just temporary debugging.
+  mesonBuildType =
+    if withDebug
+    then "debugoptimized"
+    else "release";
+  dontStrip = withDebug;
+
+  mesonFlags = [
+    "-Dwith_docs=true"
+  ];
+
+  installFlags = ["PREFIX=$(out)"];
+
+  # In debug mode, also copy src directory to store. If you then run `gdb picom`
+  # in the bin directory of picom store path, gdb finds the source files.
+  postInstall =
+    ''
+      wrapProgram $out/bin/picom-trans \
+        --prefix PATH : ${lib.makeBinPath [xwininfo]}
+    ''
+    + lib.optionalString withDebug ''
+      cp -r ../src $out/
+    '';
+
+  meta = with lib; {
+    description = "Fork of picom";
+    longDescription = ''
+           To launch with all animations as a background process you can use: picom --animations -b
+
+      To only have specific animations, enable them with cli flags (see picom --help) or add them to your picom config.
+      Fork of github.com/yshui/picom
+
+    '';
+    license = licenses.mit;
+    homepage = "https://github.com/FT-labs/picom";
+    maintainers = with maintainers; [ertes gepbird twey thiagokokada];
+    platforms = platforms.linux;
+    mainProgram = "picom";
+  };
+})

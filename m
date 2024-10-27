From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] yuki-iptv init at 0.0.15
Date: Sun, 27 Oct 2024 15:56:48 +0000
Message-ID: <351691.patch.1214083631f6@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/1214083631f6b9166a89bea12e4944489485e683
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 79 +++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/yu/yuki-iptv/package.nix

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
new file mode 100644
index 000000000000..1148e1ae82f6
--- /dev/null
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -0,0 +1,79 @@
+{
+  bash,
+  fetchurl,
+  ffmpeg,
+  gettext,
+  glib,
+  gobject-introspection,
+  lib,
+  mpv-unwrapped,
+  python3,
+  stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yuki-iptv";
+  version = "0.0.15";
+
+  src = fetchurl {
+    url = "https://codeberg.org/liya/yuki-iptv/archive/${version}.tar.gz";
+    sha256 = "sha256-8u8KoabExVqyj8ohGUl28SqIJYGfNLNl/tyHM9gwX88=";
+  };
+
+  buildInputs = [
+    ffmpeg
+    mpv-unwrapped
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    python3.pkgs.wrapPython
+  ];
+
+  pythonPath = with python3.pkgs; [
+    chardet
+    pygobject3
+    pyqt6
+    pyqt6-sip
+    requests
+    setproctitle
+    unidecode
+    wand
+  ];
+
+  preFixup = ''
+    buildPythonPath "$out $pythonPath"
+
+    wrapProgram $out/bin/yuki-iptv \
+      --prefix PYTHONPATH : "$program_PYTHONPATH" \
+      --set GI_TYPELIB_PATH "${glib.out}/lib/girepository-1.0:${gobject-introspection.out}/lib/girepository-1.0" \
+  '';
+
+  postPatch = ''
+    substituteInPlace usr/lib/yuki-iptv/yuki-iptv.py \
+      --replace __DEB_VERSION__ ${version}
+
+    substituteInPlace usr/bin/yuki-iptv \
+      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
+      --replace "python3" "${python3}/bin/python3"
+
+    substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
+      --replace "ctypes.util.find_library('mpv')" "'${lib.makeLibraryPath [ mpv-unwrapped ]}/libmpv.so'"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/* $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "IPTV player with EPG support";
+    license = licenses.cc-by-40;
+    platforms = platforms.linux;
+    homepage = "https://codeberg.org/liya/yuki-iptv";
+  };
+}

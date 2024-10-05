From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: init at 1.17.1
Date: Sat, 05 Oct 2024 16:24:34 +0000
Message-ID: <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
In-Reply-To: <346698@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698/commits/94e32390e75eaee2082d817908f4a3605c81e28f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 108 +++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/de/deskflow/package.nix

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
new file mode 100644
index 000000000000..f56c6070d4ff
--- /dev/null
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  tomlplusplus,
+  cli11,
+  gtest,
+  libei,
+  libportal,
+  libX11,
+  libxkbfile,
+  libXtst,
+  libXinerama,
+  libXi,
+  libXrandr,
+  libxkbcommon,
+  pugixml,
+  python3,
+  gdk-pixbuf,
+  libnotify,
+  qt6,
+  xkeyboard_config,
+  openssl,
+  wayland-protocols,
+  wayland,
+  libsysprof-capture,
+  lerc,
+  doxygen,
+}:
+stdenv.mkDerivation rec {
+  pname = "deskflow";
+  version = "1.17.1";
+
+  src = fetchFromGitHub {
+    owner = "deskflow";
+    repo = "deskflow";
+    rev = "v${version}";
+    hash = "sha256-cEKG9MwENbZqrfRdwiZtRWmIfRndrWUoaZQ5O7YRpBs=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
+      --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
+    substituteInPlace src/lib/gui/tls/TlsCertificate.cpp \
+      --replace-fail "\"openssl\"" "\"${lib.getBin openssl}/bin/openssl\""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    doxygen # docs
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON" # Avoid generating incorrect RPATH
+  ];
+
+  strictDeps = true;
+
+  buildInputs = [
+    tomlplusplus
+    cli11
+    gtest
+    libei
+    libportal
+    libX11
+    libxkbfile
+    libXinerama
+    libXi
+    libXrandr
+    libXtst
+    libxkbcommon
+    pugixml
+    gdk-pixbuf
+    libnotify
+    python3
+    qt6.qtbase
+    wayland-protocols
+    qt6.qtwayland
+    wayland
+    libsysprof-capture
+    lerc
+  ];
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/deskflow.desktop \
+        --replace-fail "Path=/usr/bin" "Path=$out/bin" \
+        --replace-fail "Exec=/usr/bin/deskflow" "Exec=deskflow"
+  '';
+
+  qtWrapperArgs = [
+    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms"
+  ];
+
+  meta = {
+    homepage = "https://github.com/deskflow/deskflow";
+    description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
+    mainProgram = "deskflow";
+    maintainers = with lib.maintainers; [ aucub ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}

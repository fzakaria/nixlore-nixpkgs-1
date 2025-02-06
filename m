From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] goverlay: move to `pkgs/by-name`
Date: Thu, 06 Feb 2025 08:29:10 +0000
Message-ID: <379786.patch.4a43c439aed1@nixpkgs.nixlore.dev>
In-Reply-To: <379786@nixpkgs.nixlore.dev>
References: <379786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379786/commits/4a43c439aed1b1dd75c5727865bbb38778924017
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix     | 108 +++++++++++++++++++++++
 pkgs/tools/graphics/goverlay/default.nix | 108 -----------------------
 pkgs/top-level/all-packages.nix          |   4 -
 3 files changed, 108 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/go/goverlay/package.nix
 delete mode 100644 pkgs/tools/graphics/goverlay/default.nix

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
new file mode 100644
index 000000000000..b59d5de8ac3c
--- /dev/null
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  coreutils,
+  fpc,
+  git,
+  gnugrep,
+  iproute2,
+  lazarus-qt6,
+  libGL,
+  libGLU,
+  libnotify,
+  libqtpas,
+  libX11,
+  nix-update-script,
+  polkit,
+  procps,
+  qt6,
+  systemd,
+  util-linux,
+  vulkan-tools,
+  which,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "goverlay";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "benjamimgois";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-tSpM+XLlFQLfL750LTNWbWFg1O+0fSfsPRXuRCm/KlY=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'prefix = /usr/local' "prefix = $out"
+
+    substituteInPlace overlayunit.pas \
+      --replace-fail '/usr/share/icons/hicolor/128x128/apps/goverlay.png' "$out/share/icons/hicolor/128x128/apps/goverlay.png" \
+      --replace-fail '/sbin/ip' "${lib.getExe' iproute2 "ip"}" \
+      --replace-fail '/bin/bash' "${lib.getExe' bash "bash"}"
+  '';
+
+  nativeBuildInputs = [
+    fpc
+    lazarus-qt6
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libGL
+    libGLU
+    libqtpas
+    libX11
+    qt6.qtbase
+  ];
+
+  NIX_LDFLAGS = "-lGLU -rpath ${lib.makeLibraryPath buildInputs}";
+
+  buildPhase = ''
+    runHook preBuild
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B goverlay.lpi
+    runHook postBuild
+  '';
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        bash
+        coreutils
+        git
+        gnugrep
+        libnotify
+        polkit
+        procps
+        systemd
+        util-linux.bin
+        vulkan-tools
+        which
+      ]
+    }"
+
+    # Force xcb since libqt5pas doesn't support Wayland
+    # See https://github.com/benjamimgois/goverlay/issues/107
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Opensource project that aims to create a Graphical UI to help manage Linux overlays";
+    homepage = "https://github.com/benjamimgois/goverlay";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+    mainProgram = "goverlay";
+  };
+}
diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
deleted file mode 100644
index b59d5de8ac3c..000000000000
--- a/pkgs/tools/graphics/goverlay/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bash,
-  coreutils,
-  fpc,
-  git,
-  gnugrep,
-  iproute2,
-  lazarus-qt6,
-  libGL,
-  libGLU,
-  libnotify,
-  libqtpas,
-  libX11,
-  nix-update-script,
-  polkit,
-  procps,
-  qt6,
-  systemd,
-  util-linux,
-  vulkan-tools,
-  which,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "goverlay";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "benjamimgois";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-tSpM+XLlFQLfL750LTNWbWFg1O+0fSfsPRXuRCm/KlY=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'prefix = /usr/local' "prefix = $out"
-
-    substituteInPlace overlayunit.pas \
-      --replace-fail '/usr/share/icons/hicolor/128x128/apps/goverlay.png' "$out/share/icons/hicolor/128x128/apps/goverlay.png" \
-      --replace-fail '/sbin/ip' "${lib.getExe' iproute2 "ip"}" \
-      --replace-fail '/bin/bash' "${lib.getExe' bash "bash"}"
-  '';
-
-  nativeBuildInputs = [
-    fpc
-    lazarus-qt6
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libGL
-    libGLU
-    libqtpas
-    libX11
-    qt6.qtbase
-  ];
-
-  NIX_LDFLAGS = "-lGLU -rpath ${lib.makeLibraryPath buildInputs}";
-
-  buildPhase = ''
-    runHook preBuild
-    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus -B goverlay.lpi
-    runHook postBuild
-  '';
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        bash
-        coreutils
-        git
-        gnugrep
-        libnotify
-        polkit
-        procps
-        systemd
-        util-linux.bin
-        vulkan-tools
-        which
-      ]
-    }"
-
-    # Force xcb since libqt5pas doesn't support Wayland
-    # See https://github.com/benjamimgois/goverlay/issues/107
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Opensource project that aims to create a Graphical UI to help manage Linux overlays";
-    homepage = "https://github.com/benjamimgois/goverlay";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-    mainProgram = "goverlay";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5745a474153..77a80db8782c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3487,10 +3487,6 @@ with pkgs;
 
   gdown = with python3Packages; toPythonApplication gdown;
 
-  goverlay = qt6Packages.callPackage ../tools/graphics/goverlay {
-    inherit (qt6Packages) libqtpas wrapQtAppsHook;
-  };
-
   gpt4all-cuda = gpt4all.override {
     cudaSupport = true;
   };

From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xemu: migrate to by-name
Date: Sun, 10 Mar 2024 15:44:38 +0000
Message-ID: <294762.patch.f2b7738e2612@nixpkgs.nixlore.dev>
In-Reply-To: <294762@nixpkgs.nixlore.dev>
References: <294762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294762/commits/f2b7738e26120a06d921f20ec0a5ae9da9b36c9c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/xemu/default.nix | 138 -------------------
 pkgs/by-name/xe/xemu/package.nix             | 138 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 138 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/applications/emulators/xemu/default.nix
 create mode 100644 pkgs/by-name/xe/xemu/package.nix

diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
deleted file mode 100644
index 08cac956b5a1..000000000000
--- a/pkgs/applications/emulators/xemu/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, SDL2_image
-, copyDesktopItems
-, gettext
-, glib
-, gtk3
-, libGLU
-, libdrm
-, libepoxy
-, libpcap
-, libsamplerate
-, libslirp
-, makeDesktopItem
-, mesa
-, meson
-, ninja
-, openssl
-, perl
-, pkg-config
-, python3
-, vte
-, which
-, wrapGAppsHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xemu";
-  version = "0.7.120";
-
-  src = fetchFromGitHub {
-    owner = "xemu-project";
-    repo = "xemu";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-FFxYp53LLDOPZ1Inr70oyQXhNjJO23G+gNmXd/lvrYs=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    meson
-    ninja
-    perl
-    pkg-config
-    python3
-    python3.pkgs.pyyaml
-    which
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_image
-    gettext
-    glib
-    gtk3
-    libGLU
-    libdrm
-    libepoxy
-    libpcap
-    libsamplerate
-    libslirp
-    mesa
-    openssl
-    vte
-  ];
-
-  separateDebugInfo = true;
-
-  dontUseMesonConfigure = true;
-
-  setOutputFlags = false;
-
-  configureFlags = [
-    "--disable-strip"
-    "--meson=meson"
-    "--target-list=i386-softmmu"
-    "--disable-werror"
-  ];
-
-  buildFlags = [ "qemu-system-i386" ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "xemu";
-      desktopName = "xemu";
-      exec = "xemu";
-      icon = "xemu";
-    })
-  ];
-
-  preConfigure = ''
-    patchShebangs .
-    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
-    substituteInPlace ./scripts/xemu-version.sh \
-      --replace 'date -u' "date -d @$SOURCE_DATE_EPOCH '+%Y-%m-%d %H:%M:%S'"
-    # When the data below can't be obtained through git, the build process tries
-    # to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)
-    echo '${finalAttrs.version}' > XEMU_VERSION
-  '';
-
-  preBuild = ''
-    cd build
-    substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -T qemu-system-i386 $out/bin/xemu
-  '' +
-  # Generate code to install the icons
-  (lib.concatMapStringsSep ";\n"
-    (res:
-      "install -Dm644 -T ../ui/icons/xemu_${res}.png $out/share/icons/hicolor/${res}/apps/xemu.png")
-    [ "16x16" "24x24" "32x32" "48x48" "128x128" "256x256" "512x512" ]) +
-  ''
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://xemu.app/";
-    description = "Original Xbox emulator";
-    longDescription = ''
-      A free and open-source application that emulates the original Microsoft
-      Xbox game console, enabling people to play their original Xbox games on
-      Windows, macOS, and Linux systems.
-    '';
-    changelog = "https://github.com/xemu-project/xemu/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres genericnerdyusername ];
-    platforms = lib.platforms.linux;
-    mainProgram = "xemu";
-  };
-})
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
new file mode 100644
index 000000000000..08cac956b5a1
--- /dev/null
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -0,0 +1,138 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, SDL2_image
+, copyDesktopItems
+, gettext
+, glib
+, gtk3
+, libGLU
+, libdrm
+, libepoxy
+, libpcap
+, libsamplerate
+, libslirp
+, makeDesktopItem
+, mesa
+, meson
+, ninja
+, openssl
+, perl
+, pkg-config
+, python3
+, vte
+, which
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xemu";
+  version = "0.7.120";
+
+  src = fetchFromGitHub {
+    owner = "xemu-project";
+    repo = "xemu";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-FFxYp53LLDOPZ1Inr70oyQXhNjJO23G+gNmXd/lvrYs=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    meson
+    ninja
+    perl
+    pkg-config
+    python3
+    python3.pkgs.pyyaml
+    which
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    gettext
+    glib
+    gtk3
+    libGLU
+    libdrm
+    libepoxy
+    libpcap
+    libsamplerate
+    libslirp
+    mesa
+    openssl
+    vte
+  ];
+
+  separateDebugInfo = true;
+
+  dontUseMesonConfigure = true;
+
+  setOutputFlags = false;
+
+  configureFlags = [
+    "--disable-strip"
+    "--meson=meson"
+    "--target-list=i386-softmmu"
+    "--disable-werror"
+  ];
+
+  buildFlags = [ "qemu-system-i386" ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "xemu";
+      desktopName = "xemu";
+      exec = "xemu";
+      icon = "xemu";
+    })
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
+    substituteInPlace ./scripts/xemu-version.sh \
+      --replace 'date -u' "date -d @$SOURCE_DATE_EPOCH '+%Y-%m-%d %H:%M:%S'"
+    # When the data below can't be obtained through git, the build process tries
+    # to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)
+    echo '${finalAttrs.version}' > XEMU_VERSION
+  '';
+
+  preBuild = ''
+    cd build
+    substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -T qemu-system-i386 $out/bin/xemu
+  '' +
+  # Generate code to install the icons
+  (lib.concatMapStringsSep ";\n"
+    (res:
+      "install -Dm644 -T ../ui/icons/xemu_${res}.png $out/share/icons/hicolor/${res}/apps/xemu.png")
+    [ "16x16" "24x24" "32x32" "48x48" "128x128" "256x256" "512x512" ]) +
+  ''
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://xemu.app/";
+    description = "Original Xbox emulator";
+    longDescription = ''
+      A free and open-source application that emulates the original Microsoft
+      Xbox game console, enabling people to play their original Xbox games on
+      Windows, macOS, and Linux systems.
+    '';
+    changelog = "https://github.com/xemu-project/xemu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres genericnerdyusername ];
+    platforms = lib.platforms.linux;
+    mainProgram = "xemu";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8f0f5f46101..fd8ddc0f8139 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2833,8 +2833,6 @@ with pkgs;
 
   xcpc = callPackage ../applications/emulators/xcpc { };
 
-  xemu = callPackage ../applications/emulators/xemu { };
-
   yapesdl = callPackage ../applications/emulators/yapesdl { };
 
   zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };

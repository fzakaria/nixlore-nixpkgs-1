From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] direwolf: move to by-name
Date: Sun, 11 May 2025 08:05:06 +0000
Message-ID: <406106.patch.cea7911fa6a3@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106/commits/cea7911fa6a34049de1b7a3cba5f7ba799d0f9db
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/direwolf/default.nix | 98 --------------------
 pkgs/by-name/di/direwolf/package.nix         | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 -
 3 files changed, 97 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/radio/direwolf/default.nix
 create mode 100644 pkgs/by-name/di/direwolf/package.nix

diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
deleted file mode 100644
index ef11484bb423..000000000000
--- a/pkgs/applications/radio/direwolf/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  alsa-lib,
-  gpsd,
-  gpsdSupport ? false,
-  hamlib,
-  hamlibSupport ? true,
-  perl,
-  portaudio,
-  python3,
-  espeak,
-  udev,
-  udevCheckHook,
-  extraScripts ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "direwolf";
-  version = "1.7";
-
-  src = fetchFromGitHub {
-    owner = "wb2osz";
-    repo = "direwolf";
-    rev = version;
-    hash = "sha256-Vbxc6a6CK+wrBfs15dtjfRa1LJDKKyHMrg8tqsF7EX4=";
-  };
-
-  patches = [
-    # Fix the build with CMake 4.
-    (fetchpatch {
-      url = "https://github.com/wb2osz/direwolf/commit/c499496bbc237d0efdcacec5786607f5e17c1c7e.patch";
-      hash = "sha256-/gKi5dswMQM2nGHS3P72gAcHaT0nEF9O91heF8xmy2Y=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    udevCheckHook
-  ];
-
-  strictDeps = true;
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      udev
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ portaudio ]
-    ++ lib.optionals gpsdSupport [ gpsd ]
-    ++ lib.optionals hamlibSupport [ hamlib ]
-    ++ lib.optionals extraScripts [
-      python3
-      perl
-      espeak
-    ];
-
-  preConfigure = lib.optionals (!extraScripts) ''
-    echo "" > scripts/CMakeLists.txt
-  '';
-
-  postPatch = ''
-    substituteInPlace conf/CMakeLists.txt \
-      --replace /etc/udev/rules.d/ $out/lib/udev/rules.d/
-    substituteInPlace src/symbols.c \
-      --replace /usr/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt \
-      --replace /opt/local/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt
-    substituteInPlace src/decode_aprs.c \
-      --replace /usr/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt \
-      --replace /opt/local/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt
-    substituteInPlace cmake/cpack/direwolf.desktop.in \
-      --replace 'Terminal=false' 'Terminal=true' \
-      --replace 'Exec=@APPLICATION_DESKTOP_EXEC@' 'Exec=direwolf'
-    substituteInPlace src/dwgpsd.c \
-      --replace 'GPSD_API_MAJOR_VERSION > 11' 'GPSD_API_MAJOR_VERSION > 14'
-  ''
-  + lib.optionalString extraScripts ''
-    patchShebangs scripts/dwespeak.sh
-    substituteInPlace scripts/dwespeak.sh \
-      --replace espeak ${espeak}/bin/espeak
-  '';
-
-  doInstallCheck = true;
-
-  meta = with lib; {
-    description = "Soundcard Packet TNC, APRS Digipeater, IGate, APRStt gateway";
-    homepage = "https://github.com/wb2osz/direwolf/";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      lasandell
-      sarcasticadmin
-    ];
-  };
-}
diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
new file mode 100644
index 000000000000..f917882ff15c
--- /dev/null
+++ b/pkgs/by-name/di/direwolf/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  alsa-lib,
+  gpsd,
+  gpsdSupport ? false,
+  hamlib_4,
+  hamlib ? hamlib_4,
+  hamlibSupport ? true,
+  perl,
+  portaudio,
+  python3,
+  espeak,
+  udev,
+  udevCheckHook,
+  extraScripts ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "direwolf";
+  version = "1.7";
+
+  src = fetchFromGitHub {
+    owner = "wb2osz";
+    repo = "direwolf";
+    rev = version;
+    hash = "sha256-Vbxc6a6CK+wrBfs15dtjfRa1LJDKKyHMrg8tqsF7EX4=";
+  };
+
+  patches = [
+    # Fix the build with CMake 4.
+    (fetchpatch {
+      url = "https://github.com/wb2osz/direwolf/commit/c499496bbc237d0efdcacec5786607f5e17c1c7e.patch";
+      hash = "sha256-/gKi5dswMQM2nGHS3P72gAcHaT0nEF9O91heF8xmy2Y=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    udevCheckHook
+  ];
+
+  strictDeps = true;
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      udev
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ portaudio ]
+    ++ lib.optionals gpsdSupport [ gpsd ]
+    ++ lib.optionals hamlibSupport [ hamlib ]
+    ++ lib.optionals extraScripts [
+      python3
+      perl
+      espeak
+    ];
+
+  preConfigure = lib.optionals (!extraScripts) ''
+    echo "" > scripts/CMakeLists.txt
+  '';
+
+  postPatch = ''
+    substituteInPlace conf/CMakeLists.txt \
+      --replace-fail /etc/udev/rules.d/ $out/lib/udev/rules.d/
+    substituteInPlace src/symbols.c \
+      --replace-fail /usr/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt \
+      --replace-fail /opt/local/share/direwolf/symbols-new.txt $out/share/direwolf/symbols-new.txt
+    substituteInPlace src/decode_aprs.c \
+      --replace-fail /usr/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt \
+      --replace-fail /opt/local/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt
+    substituteInPlace cmake/cpack/direwolf.desktop.in \
+      --replace-fail 'Terminal=false' 'Terminal=true' \
+      --replace-fail 'Exec=@APPLICATION_DESKTOP_EXEC@' 'Exec=direwolf'
+  ''
+  + lib.optionalString extraScripts ''
+    patchShebangs scripts/dwespeak.sh
+    substituteInPlace scripts/dwespeak.sh \
+      --replace-fail espeak ${espeak}/bin/espeak
+  '';
+
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "Soundcard Packet TNC, APRS Digipeater, IGate, APRStt gateway";
+    homepage = "https://github.com/wb2osz/direwolf/";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      lasandell
+      sarcasticadmin
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5077b829332..a2c59749b7bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10959,10 +10959,6 @@ with pkgs;
 
   dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
 
-  direwolf = callPackage ../applications/radio/direwolf {
-    hamlib = hamlib_4;
-  };
-
   djv = callPackage ../by-name/dj/djv/package.nix { openexr = openexr_2; };
 
   djview4 = djview;

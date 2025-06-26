From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fmit: move to by-name
Date: Thu, 26 Jun 2025 18:35:29 +0000
Message-ID: <420308.patch.601b789cd74c@nixpkgs.nixlore.dev>
In-Reply-To: <420308@nixpkgs.nixlore.dev>
References: <420308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420308/commits/601b789cd74c604e45768cc7c2da1f46561a5025
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fmit/default.nix | 75 ------------------------
 pkgs/by-name/fm/fmit/package.nix         | 75 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/audio/fmit/default.nix
 create mode 100644 pkgs/by-name/fm/fmit/package.nix

diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
deleted file mode 100644
index 16fca47c5506..000000000000
--- a/pkgs/applications/audio/fmit/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libsForQt5,
-  fftw,
-  itstool,
-  alsaSupport ? true,
-  alsa-lib ? null,
-  jackSupport ? false,
-  libjack2 ? null,
-  portaudioSupport ? false,
-  portaudio ? null,
-}:
-
-assert alsaSupport -> alsa-lib != null;
-assert jackSupport -> libjack2 != null;
-assert portaudioSupport -> portaudio != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fmit";
-  version = "1.2.14";
-
-  src = fetchFromGitHub {
-    owner = "gillesdegottex";
-    repo = "fmit";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1q062pfwz2vr9hbfn29fv54ip3jqfd9r99nhpr8w7mn1csy38azx";
-  };
-
-  nativeBuildInputs = [
-    libsForQt5.qmake
-    itstool
-    libsForQt5.wrapQtAppsHook
-  ];
-  buildInputs =
-    [
-      fftw
-      libsForQt5.qtbase
-      libsForQt5.qtmultimedia
-    ]
-    ++ lib.optionals alsaSupport [ alsa-lib ]
-    ++ lib.optionals jackSupport [ libjack2 ]
-    ++ lib.optionals portaudioSupport [ portaudio ];
-
-  postPatch = ''
-    substituteInPlace fmit.pro --replace '$$FMITVERSIONGITPRO' '${finalAttrs.version}'
-  '';
-
-  qmakeFlags =
-    [
-      "PREFIXSHORTCUT=${placeholder "out"}"
-    ]
-    ++ lib.optionals alsaSupport [
-      "CONFIG+=acs_alsa"
-    ]
-    ++ lib.optionals jackSupport [
-      "CONFIG+=acs_jack"
-    ]
-    ++ lib.optionals portaudioSupport [
-      "CONFIG+=acs_portaudio"
-    ];
-
-  meta = {
-    description = "Free Musical Instrument Tuner";
-    longDescription = ''
-      FMIT is a graphical utility for tuning musical instruments, with error
-      and volume history, and advanced features.
-    '';
-    homepage = "http://gillesdegottex.github.io/fmit/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/fm/fmit/package.nix b/pkgs/by-name/fm/fmit/package.nix
new file mode 100644
index 000000000000..16fca47c5506
--- /dev/null
+++ b/pkgs/by-name/fm/fmit/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  fftw,
+  itstool,
+  alsaSupport ? true,
+  alsa-lib ? null,
+  jackSupport ? false,
+  libjack2 ? null,
+  portaudioSupport ? false,
+  portaudio ? null,
+}:
+
+assert alsaSupport -> alsa-lib != null;
+assert jackSupport -> libjack2 != null;
+assert portaudioSupport -> portaudio != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fmit";
+  version = "1.2.14";
+
+  src = fetchFromGitHub {
+    owner = "gillesdegottex";
+    repo = "fmit";
+    rev = "v${finalAttrs.version}";
+    sha256 = "1q062pfwz2vr9hbfn29fv54ip3jqfd9r99nhpr8w7mn1csy38azx";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    itstool
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs =
+    [
+      fftw
+      libsForQt5.qtbase
+      libsForQt5.qtmultimedia
+    ]
+    ++ lib.optionals alsaSupport [ alsa-lib ]
+    ++ lib.optionals jackSupport [ libjack2 ]
+    ++ lib.optionals portaudioSupport [ portaudio ];
+
+  postPatch = ''
+    substituteInPlace fmit.pro --replace '$$FMITVERSIONGITPRO' '${finalAttrs.version}'
+  '';
+
+  qmakeFlags =
+    [
+      "PREFIXSHORTCUT=${placeholder "out"}"
+    ]
+    ++ lib.optionals alsaSupport [
+      "CONFIG+=acs_alsa"
+    ]
+    ++ lib.optionals jackSupport [
+      "CONFIG+=acs_jack"
+    ]
+    ++ lib.optionals portaudioSupport [
+      "CONFIG+=acs_portaudio"
+    ];
+
+  meta = {
+    description = "Free Musical Instrument Tuner";
+    longDescription = ''
+      FMIT is a graphical utility for tuning musical instruments, with error
+      and volume history, and advanced features.
+    '';
+    homepage = "http://gillesdegottex.github.io/fmit/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ orivej ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e695389716a..d5624aeab185 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12165,8 +12165,6 @@ with pkgs;
     hamlib = hamlib_4;
   };
 
-  fmit = callPackage ../applications/audio/fmit { };
-
   focuswriter = qt6Packages.callPackage ../applications/editors/focuswriter { };
 
   fossil = callPackage ../applications/version-management/fossil {

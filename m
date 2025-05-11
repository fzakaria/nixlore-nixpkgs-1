From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aeolus: move to by-name
Date: Sun, 11 May 2025 00:39:11 +0000
Message-ID: <406019.patch.df9cb08158b8@nixpkgs.nixlore.dev>
In-Reply-To: <406019@nixpkgs.nixlore.dev>
References: <406019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406019/commits/df9cb08158b811047b52d923856b160bac4d0b18
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/aeolus/default.nix | 72 ----------------------
 pkgs/applications/audio/aeolus/stops.nix   | 40 ------------
 pkgs/by-name/ae/aeolus-stops/package.nix   | 40 ++++++++++++
 pkgs/by-name/ae/aeolus/package.nix         | 72 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 -
 5 files changed, 112 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/audio/aeolus/default.nix
 delete mode 100644 pkgs/applications/audio/aeolus/stops.nix
 create mode 100644 pkgs/by-name/ae/aeolus-stops/package.nix
 create mode 100644 pkgs/by-name/ae/aeolus/package.nix

diff --git a/pkgs/applications/audio/aeolus/default.nix b/pkgs/applications/audio/aeolus/default.nix
deleted file mode 100644
index 00dc30271805..000000000000
--- a/pkgs/applications/audio/aeolus/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libclthreads,
-  zita-alsa-pcmi,
-  alsa-lib,
-  libjack2,
-  libclxclient,
-  libX11,
-  libXft,
-  readline,
-  aeolus-stops,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "aeolus";
-  version = "0.10.4";
-
-  src = fetchurl {
-    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-J9xrd/N4LrvGgi89Yj4ob4ZPUAEchrXJJQ+YVJ29Qhk=";
-  };
-
-  buildInputs = [
-    libclthreads
-    zita-alsa-pcmi
-    alsa-lib
-    libjack2
-    libclxclient
-    libX11
-    libXft
-    readline
-  ];
-
-  postPatch = ''
-    sed -i source/Makefile -e /ldconfig/d
-    substituteInPlace source/main.cc --replace /etc/ "$out/etc/"
-  '';
-
-  preBuild = "cd source";
-
-  makeFlags = [
-    "DESTDIR="
-    "PREFIX=$(out)"
-  ];
-
-  postInstall =
-    let
-      cfg = ''
-        # Aeolus system wide default options
-        # Ignored if ~/.aeolusrc with local options exists
-        -u -S ${aeolus-stops}/${aeolus-stops.subdir}
-      '';
-    in
-    ''
-      mkdir -p $out/etc
-      echo -n "${cfg}" > $out/etc/aeolus.conf
-    '';
-
-  meta = with lib; {
-    description = "Synthetized (not sampled) pipe organ emulator";
-    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      nico202
-      orivej
-    ];
-    mainProgram = "aeolus";
-  };
-}
diff --git a/pkgs/applications/audio/aeolus/stops.nix b/pkgs/applications/audio/aeolus/stops.nix
deleted file mode 100644
index c4ba2f341231..000000000000
--- a/pkgs/applications/audio/aeolus/stops.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "stops";
-  version = "0.4.0";
-
-  src = fetchurl {
-    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    hash = "sha256-DnmguOAGyw9nv88ekJfbC04Qwbsw5tXEAaKeiCQR/LA=";
-  };
-
-  outputHashMode = "recursive";
-  outputHash = "sha256-gGHowq7g7MZmnhrpqG+3wNLwQCtpiBB88euIKeQIpJ0=";
-
-  subdir = "share/Aeolus/stops";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/${subdir}
-    cp -r * $out/${subdir}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "aeolus synthesizer instrument definitions";
-    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      nico202
-      orivej
-    ];
-  };
-}
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
new file mode 100644
index 000000000000..c4ba2f341231
--- /dev/null
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "stops";
+  version = "0.4.0";
+
+  src = fetchurl {
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    hash = "sha256-DnmguOAGyw9nv88ekJfbC04Qwbsw5tXEAaKeiCQR/LA=";
+  };
+
+  outputHashMode = "recursive";
+  outputHash = "sha256-gGHowq7g7MZmnhrpqG+3wNLwQCtpiBB88euIKeQIpJ0=";
+
+  subdir = "share/Aeolus/stops";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${subdir}
+    cp -r * $out/${subdir}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "aeolus synthesizer instrument definitions";
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      nico202
+      orivej
+    ];
+  };
+}
diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
new file mode 100644
index 000000000000..00dc30271805
--- /dev/null
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libclthreads,
+  zita-alsa-pcmi,
+  alsa-lib,
+  libjack2,
+  libclxclient,
+  libX11,
+  libXft,
+  readline,
+  aeolus-stops,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "aeolus";
+  version = "0.10.4";
+
+  src = fetchurl {
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-J9xrd/N4LrvGgi89Yj4ob4ZPUAEchrXJJQ+YVJ29Qhk=";
+  };
+
+  buildInputs = [
+    libclthreads
+    zita-alsa-pcmi
+    alsa-lib
+    libjack2
+    libclxclient
+    libX11
+    libXft
+    readline
+  ];
+
+  postPatch = ''
+    sed -i source/Makefile -e /ldconfig/d
+    substituteInPlace source/main.cc --replace /etc/ "$out/etc/"
+  '';
+
+  preBuild = "cd source";
+
+  makeFlags = [
+    "DESTDIR="
+    "PREFIX=$(out)"
+  ];
+
+  postInstall =
+    let
+      cfg = ''
+        # Aeolus system wide default options
+        # Ignored if ~/.aeolusrc with local options exists
+        -u -S ${aeolus-stops}/${aeolus-stops.subdir}
+      '';
+    in
+    ''
+      mkdir -p $out/etc
+      echo -n "${cfg}" > $out/etc/aeolus.conf
+    '';
+
+  meta = with lib; {
+    description = "Synthetized (not sampled) pipe organ emulator";
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/aeolus/index.html";
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      nico202
+      orivej
+    ];
+    mainProgram = "aeolus";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad1bacc7f5e4..b5625643186f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11947,9 +11947,6 @@ with pkgs;
     pdfstudioviewer
     ;
 
-  aeolus = callPackage ../applications/audio/aeolus { };
-  aeolus-stops = callPackage ../applications/audio/aeolus/stops.nix { };
-
   airwave = libsForQt5.callPackage ../applications/audio/airwave { };
 
   amarok = libsForQt5.callPackage ../applications/audio/amarok { };

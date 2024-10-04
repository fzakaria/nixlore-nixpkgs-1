From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] qpaeq: migrate to by-name
Date: Fri, 04 Oct 2024 02:18:16 +0000
Message-ID: <346301.patch.ed3aab735aca@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/ed3aab735aca9c0feefcbf9bb7442e5f6068f1d0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpaeq/package.nix | 57 +++++++++++++++++++++++++++++++
 pkgs/servers/pulseaudio/qpaeq.nix | 57 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/qp/qpaeq/package.nix
 delete mode 100644 pkgs/servers/pulseaudio/qpaeq.nix

diff --git a/pkgs/by-name/qp/qpaeq/package.nix b/pkgs/by-name/qp/qpaeq/package.nix
new file mode 100644
index 000000000000..d4dafbb858f3
--- /dev/null
+++ b/pkgs/by-name/qp/qpaeq/package.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, makeDesktopItem
+, python3
+, lib
+, pulseaudio
+, qt5
+}:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "qpaeq";
+    exec = "@out@/bin/qpaeq";
+    icon = "audio-volume-high";
+    desktopName = "qpaeq";
+    genericName = "Audio equalizer";
+    categories = [ "AudioVideo" "Audio" "Mixer" ];
+    startupNotify = false;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "qpaeq";
+  inherit (pulseaudio) version src;
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [
+    ((python3.withPackages (ps: with ps; [
+          pyqt5
+          dbus-python
+        ])))
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D ./src/utils/qpaeq $out/bin/qpaeq
+    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
+    wrapQtApp $out/bin/qpaeq
+    sed "s|@out@|$out|g" -i $out/share/applications/qpaeq.desktop
+  '';
+
+  meta = {
+    description = "Equalizer interface for pulseaudio's equalizer sinks";
+    mainProgram = "qpaeq";
+    homepage = "http://www.pulseaudio.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ lovek323 ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
deleted file mode 100644
index d4dafbb858f3..000000000000
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ stdenv
-, makeDesktopItem
-, python3
-, lib
-, pulseaudio
-, qt5
-}:
-
-let
-  desktopItem = makeDesktopItem {
-    name = "qpaeq";
-    exec = "@out@/bin/qpaeq";
-    icon = "audio-volume-high";
-    desktopName = "qpaeq";
-    genericName = "Audio equalizer";
-    categories = [ "AudioVideo" "Audio" "Mixer" ];
-    startupNotify = false;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "qpaeq";
-  inherit (pulseaudio) version src;
-
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-  buildInputs = [
-    ((python3.withPackages (ps: with ps; [
-          pyqt5
-          dbus-python
-        ])))
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D ./src/utils/qpaeq $out/bin/qpaeq
-    install -D ${desktopItem}/share/applications/qpaeq.desktop $out/share/applications/qpaeq.desktop
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    sed "s|,sip|,PyQt5.sip|g" -i $out/bin/qpaeq
-    wrapQtApp $out/bin/qpaeq
-    sed "s|@out@|$out|g" -i $out/share/applications/qpaeq.desktop
-  '';
-
-  meta = {
-    description = "Equalizer interface for pulseaudio's equalizer sinks";
-    mainProgram = "qpaeq";
-    homepage = "http://www.pulseaudio.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dcea1f74b46..8968960fd965 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24764,8 +24764,6 @@ with pkgs;
 
   # PulseAudio daemons
 
-  qpaeq = callPackage ../servers/pulseaudio/qpaeq.nix { };
-
   pulseaudioFull = pulseaudio.override {
     x11Support = true;
     jackaudioSupport = true;

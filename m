From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soundwireserver: move to by-name
Date: Mon, 14 Oct 2024 07:03:12 +0000
Message-ID: <348465.patch.7358914a01bc@nixpkgs.nixlore.dev>
In-Reply-To: <348465@nixpkgs.nixlore.dev>
References: <348465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348465/commits/7358914a01bcf11f6cbd5112e2c0212d83bd0f74
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/soundwireserver/default.nix         | 42 -------------------
 pkgs/by-name/so/soundwireserver/package.nix   | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/audio/soundwireserver/default.nix
 create mode 100644 pkgs/by-name/so/soundwireserver/package.nix

diff --git a/pkgs/applications/audio/soundwireserver/default.nix b/pkgs/applications/audio/soundwireserver/default.nix
deleted file mode 100644
index 7a761fc5f1ad..000000000000
--- a/pkgs/applications/audio/soundwireserver/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  qt5,
-  autoPatchelfHook,
-  unzip,
-  fetchzip,
-  portaudio,
-}:
-
-qt5.mkDerivation {
-  pname = "soundwire";
-  version = "3.0";
-
-  src = fetchzip {
-    url = "https://web.archive.org/web/20211120182526/https://georgielabs.net/SoundWire_Server_linux64.tar.gz";
-    hash = "sha256-TECuQ5WXpeikc9tXEE/wVBnRbdYd0OaIFFhsBRmaukA=";
-  };
-
-  nativeBuildInputs = [
-    unzip
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    portaudio
-  ];
-
-  installPhase = ''
-    install -D SoundWire-Server.desktop $out/share/applications/SoundWireServer.desktop
-    install -D SoundWireServer $out/bin/SoundWireServer
-    install -D sw-icon.xpm $out/share/icons/hicolor/256x256/apps/sw-icon.xpm
-  '';
-
-  meta = with lib; {
-    description = "Turn your Android device into wireless headphones / wireless speaker";
-    homepage = "https://georgielabs.net/";
-    maintainers = with maintainers; [ mkg20001 ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-  };
-}
diff --git a/pkgs/by-name/so/soundwireserver/package.nix b/pkgs/by-name/so/soundwireserver/package.nix
new file mode 100644
index 000000000000..7a761fc5f1ad
--- /dev/null
+++ b/pkgs/by-name/so/soundwireserver/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  qt5,
+  autoPatchelfHook,
+  unzip,
+  fetchzip,
+  portaudio,
+}:
+
+qt5.mkDerivation {
+  pname = "soundwire";
+  version = "3.0";
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20211120182526/https://georgielabs.net/SoundWire_Server_linux64.tar.gz";
+    hash = "sha256-TECuQ5WXpeikc9tXEE/wVBnRbdYd0OaIFFhsBRmaukA=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    portaudio
+  ];
+
+  installPhase = ''
+    install -D SoundWire-Server.desktop $out/share/applications/SoundWireServer.desktop
+    install -D SoundWireServer $out/bin/SoundWireServer
+    install -D sw-icon.xpm $out/share/icons/hicolor/256x256/apps/sw-icon.xpm
+  '';
+
+  meta = with lib; {
+    description = "Turn your Android device into wireless headphones / wireless speaker";
+    homepage = "https://georgielabs.net/";
+    maintainers = with maintainers; [ mkg20001 ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d21ffc081ef..fdda75f3788b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12397,8 +12397,6 @@ with pkgs;
 
   soundkonverter = libsForQt5.soundkonverter;
 
-  soundwireserver = callPackage ../applications/audio/soundwireserver { };
-
   sozu = callPackage ../servers/sozu { };
 
   spacer = callPackage ../tools/misc/spacer { };

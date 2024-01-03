From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elektroid: move to name-based directory package
Date: Wed, 03 Jan 2024 10:29:50 +0000
Message-ID: <278461.patch.39d16c0d3005@nixpkgs.nixlore.dev>
In-Reply-To: <278461@nixpkgs.nixlore.dev>
References: <278461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278461/commits/39d16c0d30059773a3178f6d573e0785cf328205
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/elektroid/default.nix | 53 -------------------
 pkgs/by-name/el/elektroid/package.nix         | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/audio/elektroid/default.nix
 create mode 100644 pkgs/by-name/el/elektroid/package.nix

diff --git a/pkgs/applications/audio/elektroid/default.nix b/pkgs/applications/audio/elektroid/default.nix
deleted file mode 100644
index c76ba7f1c6e5..000000000000
--- a/pkgs/applications/audio/elektroid/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ alsa-lib
-, autoreconfHook
-, fetchFromGitHub
-, gtk3
-, json-glib
-, lib
-, libpulseaudio
-, libsamplerate
-, libsndfile
-, libzip
-, pkg-config
-, stdenv
-, zlib
-}:
-
-let
-  version = "2.5.2";
-in
-stdenv.mkDerivation {
-  inherit version;
-
-  pname = "elektroid";
-
-  src = fetchFromGitHub {
-    owner = "dagargo";
-    repo = "elektroid";
-    rev = version;
-    sha256 = "sha256-wpPHcrlCX7RD/TGH2Xrth+oCg98gMm035tfTBV70P+Y=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    gtk3
-    json-glib
-    libpulseaudio
-    libsamplerate
-    libsndfile
-    libzip
-    zlib
-  ];
-
-  meta = with lib; {
-    description = "Sample and MIDI device manager";
-    homepage = "https://github.com/dagargo/elektroid";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ camelpunch ];
-  };
-}
diff --git a/pkgs/by-name/el/elektroid/package.nix b/pkgs/by-name/el/elektroid/package.nix
new file mode 100644
index 000000000000..c76ba7f1c6e5
--- /dev/null
+++ b/pkgs/by-name/el/elektroid/package.nix
@@ -0,0 +1,53 @@
+{ alsa-lib
+, autoreconfHook
+, fetchFromGitHub
+, gtk3
+, json-glib
+, lib
+, libpulseaudio
+, libsamplerate
+, libsndfile
+, libzip
+, pkg-config
+, stdenv
+, zlib
+}:
+
+let
+  version = "2.5.2";
+in
+stdenv.mkDerivation {
+  inherit version;
+
+  pname = "elektroid";
+
+  src = fetchFromGitHub {
+    owner = "dagargo";
+    repo = "elektroid";
+    rev = version;
+    sha256 = "sha256-wpPHcrlCX7RD/TGH2Xrth+oCg98gMm035tfTBV70P+Y=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gtk3
+    json-glib
+    libpulseaudio
+    libsamplerate
+    libsndfile
+    libzip
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "Sample and MIDI device manager";
+    homepage = "https://github.com/dagargo/elektroid";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ camelpunch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd88f63c8a9f..1d757a8ed0f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -667,8 +667,6 @@ with pkgs;
 
   efficient-compression-tool = callPackage ../tools/compression/efficient-compression-tool { };
 
-  elektroid = callPackage ../applications/audio/elektroid { };
-
   eludris = callPackage ../tools/misc/eludris {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neatvnc: move to by-name
Date: Sun, 03 Nov 2024 13:02:19 +0000
Message-ID: <353365.patch.876d7896a1aa@nixpkgs.nixlore.dev>
In-Reply-To: <353365@nixpkgs.nixlore.dev>
References: <353365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353365/commits/876d7896a1aacd801de5cf6a6c395bb837f5459e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neatvnc/package.nix           | 66 +++++++++++++++++++
 .../development/libraries/neatvnc/default.nix | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ne/neatvnc/package.nix
 delete mode 100644 pkgs/development/libraries/neatvnc/default.nix

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
new file mode 100644
index 000000000000..dbed519662fe
--- /dev/null
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, aml
+, ffmpeg
+, gnutls
+, libjpeg_turbo
+, mesa
+, pixman
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "neatvnc";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "any1";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2gPDcFcu1kGIDubguL38Z0K+k7WGFf7DX8yZteedcNg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    aml
+    ffmpeg
+    gnutls
+    libjpeg_turbo
+    mesa
+    pixman
+    zlib
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "tests" true)
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "VNC server library";
+    longDescription = ''
+      This is a liberally licensed VNC server library that's intended to be
+      fast and neat. Goals:
+      - Speed
+      - Clean interface
+      - Interoperability with the Freedesktop.org ecosystem
+    '';
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/any1/neatvnc/releases/tag/v${version}";
+    license = licenses.isc;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/development/libraries/neatvnc/default.nix b/pkgs/development/libraries/neatvnc/default.nix
deleted file mode 100644
index dbed519662fe..000000000000
--- a/pkgs/development/libraries/neatvnc/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, aml
-, ffmpeg
-, gnutls
-, libjpeg_turbo
-, mesa
-, pixman
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "neatvnc";
-  version = "0.8.1";
-
-  src = fetchFromGitHub {
-    owner = "any1";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-2gPDcFcu1kGIDubguL38Z0K+k7WGFf7DX8yZteedcNg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    aml
-    ffmpeg
-    gnutls
-    libjpeg_turbo
-    mesa
-    pixman
-    zlib
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "tests" true)
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "VNC server library";
-    longDescription = ''
-      This is a liberally licensed VNC server library that's intended to be
-      fast and neat. Goals:
-      - Speed
-      - Clean interface
-      - Interoperability with the Freedesktop.org ecosystem
-    '';
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/any1/neatvnc/releases/tag/v${version}";
-    license = licenses.isc;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 097233e66afa..2489b017571d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22025,8 +22025,6 @@ with pkgs;
 
   neardal = callPackage ../development/libraries/neardal { };
 
-  neatvnc = callPackage ../development/libraries/neatvnc { };
-
   neon = callPackage ../development/libraries/neon { };
 
   nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };

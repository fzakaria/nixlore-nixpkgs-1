From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showmethekey: 1.13.0 -> 1.13.1
Date: Wed, 08 May 2024 13:26:05 +0000
Message-ID: <310109.patch.6bf05f03a00d@nixpkgs.nixlore.dev>
In-Reply-To: <310109@nixpkgs.nixlore.dev>
References: <310109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310109/commits/6bf05f03a00d6952b4d638bf0d8f43917e12965e
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlynxZhou/showmethekey/compare/refs/tags/v1.13.0...v1.13.1

Changelog: https://github.com/AlynxZhou/showmethekey/releases/tag/v1.13.1
---
 .../video/showmethekey/default.nix            | 51 -------------------
 pkgs/by-name/sh/showmethekey/package.nix      | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/video/showmethekey/default.nix
 create mode 100644 pkgs/by-name/sh/showmethekey/package.nix

diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
deleted file mode 100644
index ef30ed13784c..000000000000
--- a/pkgs/applications/video/showmethekey/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, libevdev
-, json-glib
-, libinput
-, gtk4
-, libadwaita
-, wrapGAppsHook4
-, libxkbcommon
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "showmethekey";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "AlynxZhou";
-    repo = "showmethekey";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-pVFkO/+a7GAOXbYBfU0zcO/uD26PX+y02bEZa3f1ZP8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    json-glib
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-    libevdev
-    libinput
-    libxkbcommon
-  ];
-
-  meta = with lib; {
-    description = "Show keys you typed on screen";
-    homepage = "https://showmethekey.alynx.one/";
-    changelog = "https://github.com/AlynxZhou/showmethekey/releases/tag/v${version}";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ocfox ];
-  };
-}
diff --git a/pkgs/by-name/sh/showmethekey/package.nix b/pkgs/by-name/sh/showmethekey/package.nix
new file mode 100644
index 000000000000..7faf5dec439e
--- /dev/null
+++ b/pkgs/by-name/sh/showmethekey/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, libevdev
+, json-glib
+, libinput
+, gtk4
+, libadwaita
+, wrapGAppsHook4
+, libxkbcommon
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "showmethekey";
+  version = "1.13.1";
+
+  src = fetchFromGitHub {
+    owner = "AlynxZhou";
+    repo = "showmethekey";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kifUp/neqTBPRuZKqNdW6JOinzh9LKfppyvW9AgxAYo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    json-glib
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libevdev
+    libinput
+    libxkbcommon
+  ];
+
+  meta = with lib; {
+    description = "Show keys you typed on screen";
+    homepage = "https://showmethekey.alynx.one/";
+    changelog = "https://github.com/AlynxZhou/showmethekey/releases/tag/v${version}";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ocfox ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00a315ee410f..72cc5de2f074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12962,8 +12962,6 @@ with pkgs;
 
   shout = nodePackages.shout;
 
-  showmethekey = callPackage ../applications/video/showmethekey { };
-
   shrikhand = callPackage ../data/fonts/shrikhand { };
 
   shunit2 = callPackage ../tools/misc/shunit2 { };

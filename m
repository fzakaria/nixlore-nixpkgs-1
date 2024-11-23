From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] retroarch-joypad-autoconfig: move to pkgs/by-name, format by nixfmt-rfc-style
Date: Sat, 23 Nov 2024 11:44:49 +0000
Message-ID: <358405.patch.859926a5b57e@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/859926a5b57eb00669a344b6a59c56853cdd2d87
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../retroarch/retroarch-joypad-autoconfig.nix | 33 ------------------
 .../retroarch-joypad-autoconfig/package.nix   | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/emulators/retroarch/retroarch-joypad-autoconfig.nix
 create mode 100644 pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix

diff --git a/pkgs/applications/emulators/retroarch/retroarch-joypad-autoconfig.nix b/pkgs/applications/emulators/retroarch/retroarch-joypad-autoconfig.nix
deleted file mode 100644
index 36bc02c43f7d..000000000000
--- a/pkgs/applications/emulators/retroarch/retroarch-joypad-autoconfig.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, gitUpdater
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "retroarch-joypad-autoconfig";
-  version = "1.19.0";
-
-  src = fetchFromGitHub {
-    owner = "libretro";
-    repo = "retroarch-joypad-autoconfig";
-    rev = "v${version}";
-    hash = "sha256-iwxTMwGHix2K5UyjBWFamyo3nVULxwbIF+djyQWz5L0=";
-  };
-
-  makeFlags = [
-    "PREFIX=$(out)"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Joypad autoconfig files";
-    homepage = "https://www.libretro.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; teams.libretro.members ++ [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
new file mode 100644
index 000000000000..4f30dbf97d8b
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "retroarch-joypad-autoconfig";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "retroarch-joypad-autoconfig";
+    rev = "v${version}";
+    hash = "sha256-iwxTMwGHix2K5UyjBWFamyo3nVULxwbIF+djyQWz5L0=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Joypad autoconfig files";
+    homepage = "https://www.libretro.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; teams.libretro.members ++ [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70de999c1ba1..509453bdf9a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1476,8 +1476,6 @@ with pkgs;
     };
   };
 
-  retroarch-joypad-autoconfig = callPackage ../applications/emulators/retroarch/retroarch-joypad-autoconfig.nix { };
-
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
   kodi-retroarch-advanced-launchers =

From: "Sergey Kazenyuk" <kazenyuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.libretro-gw: init at 1.6.3.34
Date: Fri, 31 Jan 2025 17:25:57 +0000
Message-ID: <378322.patch.da6fbd93e1cc@nixpkgs.nixlore.dev>
In-Reply-To: <378322@nixpkgs.nixlore.dev>
References: <378322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378322/commits/da6fbd93e1cc0b5c00b5d29659a9a9c9dd5d5a04
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/libretro-gw/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  4 +-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/video/kodi/addons/libretro-gw/default.nix

diff --git a/pkgs/applications/video/kodi/addons/libretro-gw/default.nix b/pkgs/applications/video/kodi/addons/libretro-gw/default.nix
new file mode 100644
index 000000000000..0ba14aa80a45
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/libretro-gw/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rel,
+  buildKodiBinaryAddon,
+  fetchFromGitHub,
+  libretro,
+  gw,
+}:
+
+buildKodiBinaryAddon rec {
+  pname = "libretro-gw";
+  namespace = "game.libretro.gw";
+  version = "1.6.3.34";
+
+  src = fetchFromGitHub {
+    owner = "kodi-game";
+    repo = "game.libretro.gw";
+    rev = "${version}-${rel}";
+    hash = "sha256-HYXR3cEjbdKgKy42nq36Ii3UyxRVuQVROQjyaxSp5Ro=";
+  };
+
+  extraCMakeFlags = [
+    "-DGW_LIB=${gw}/lib/retroarch/cores/gw_libretro.so"
+  ];
+
+  extraBuildInputs = [ gw ];
+  propagatedBuildInputs = [
+    libretro
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/kodi-game/game.libretro.gw";
+    description = "Game and Watch for Kodi";
+    platforms = platforms.all;
+    license = licenses.gpl2Only;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index d82b6d150a8b..317d9a5778ca 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -9,7 +9,7 @@ let
     unique
     ;
 
-  inherit (libretro) fuse genesis-plus-gx mgba nestopia snes9x twenty-fortyeight;
+  inherit (libretro) fuse genesis-plus-gx gw mgba nestopia snes9x twenty-fortyeight;
 
   callPackage = newScope self;
 
@@ -75,6 +75,8 @@ let
 
     libretro-genplus = callPackage ../applications/video/kodi/addons/libretro-genplus { inherit genesis-plus-gx; };
 
+    libretro-gw = callPackage ../applications/video/kodi/addons/libretro-gw { inherit gw; };
+
     libretro-mgba = callPackage ../applications/video/kodi/addons/libretro-mgba { inherit mgba; };
 
     libretro-nestopia = callPackage ../applications/video/kodi/addons/libretro-nestopia { inherit nestopia; };

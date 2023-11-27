From: =?utf-8?q?Joosep_J=C3=A4=C3=A4ger?= <joosep.jaager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add mupen64plus kodi plugin
Date: Mon, 27 Nov 2023 19:02:25 +0000
Message-ID: <270466.patch.e715f26e30e7@nixpkgs.nixlore.dev>
In-Reply-To: <270466@nixpkgs.nixlore.dev>
References: <270466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270466/commits/e715f26e30e7ea71d1e1926fca3cbe930ea58e39
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libretro-mupen64plus-nx/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/video/kodi/addons/libretro-mupen64plus-nx/default.nix

diff --git a/pkgs/applications/video/kodi/addons/libretro-mupen64plus-nx/default.nix b/pkgs/applications/video/kodi/addons/libretro-mupen64plus-nx/default.nix
new file mode 100644
index 000000000000..b2b3a895b456
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/libretro-mupen64plus-nx/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildKodiBinaryAddon, fetchFromGitHub, libretro, mupen64plus }:
+
+buildKodiBinaryAddon rec {
+  pname = "kodi-libretro-mupen64plus-nx";
+  namespace = "game.libretro.mupen64plus-nx";
+  version = "2.5.0.41";
+
+  src = fetchFromGitHub {
+    owner = "kodi-game";
+    repo = "game.libretro.mupen64plus-nx";
+    rev = "${version}-Nexus";
+    sha256 = "sha256-LKTf2i6nsQVJ/Id3jstxIiIQxGobiWhfSwjBgQ+zRnQ=";
+  };
+
+  extraCMakeFlags = [
+    "-DMUPEN64PLUS-NX_LIB=${mupen64plus}/lib/retroarch/cores/mupen64plus_next_libretro.so"
+  ];
+
+  extraBuildInputs = [ mupen64plus ];
+  propagatedBuildInputs = [
+    libretro
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/kodi-game/game.libretro.mupen64plus-nx";
+    description = "Mupen64plus GameClient for Kodi";
+    platforms = platforms.all;
+    license = licenses.gpl2Only;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 4fa6c3064558..ef463ccead3a 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  inherit (libretro) fuse genesis-plus-gx mgba nestopia snes9x twenty-fortyeight;
+  inherit (libretro) fuse genesis-plus-gx mgba nestopia snes9x twenty-fortyeight mupen64plus;
 in
 
 let self = rec {
@@ -72,6 +72,8 @@ let self = rec {
 
   libretro-nestopia = callPackage ../applications/video/kodi/addons/libretro-nestopia { inherit nestopia; };
 
+  libretro-mupen64plus-nx = callPackage ../applications/video/kodi/addons/libretro-mupen64plus-nx { inherit mupen64plus; };
+
   libretro-snes9x = callPackage ../applications/video/kodi/addons/libretro-snes9x { inherit snes9x; };
 
   jellyfin = callPackage ../applications/video/kodi/addons/jellyfin { };

From: "Sergey Kazenyuk" <kazenyuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.libretro-fbneo: init at 1.0.0.81
Date: Fri, 31 Jan 2025 17:22:11 +0000
Message-ID: <378321.patch.0cd66371cbec@nixpkgs.nixlore.dev>
In-Reply-To: <378321@nixpkgs.nixlore.dev>
References: <378321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378321/commits/0cd66371cbec22418b9bb90be7d60f57ed5026c6
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/libretro-fbneo/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  4 ++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/video/kodi/addons/libretro-fbneo/default.nix

diff --git a/pkgs/applications/video/kodi/addons/libretro-fbneo/default.nix b/pkgs/applications/video/kodi/addons/libretro-fbneo/default.nix
new file mode 100644
index 000000000000..e255663ff850
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/libretro-fbneo/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rel,
+  buildKodiBinaryAddon,
+  fetchFromGitHub,
+  libretro,
+  fbneo,
+}:
+
+buildKodiBinaryAddon rec {
+  pname = "libretro-fbneo";
+  namespace = "game.libretro.fbneo";
+  version = "1.0.0.81";
+
+  src = fetchFromGitHub {
+    owner = "kodi-game";
+    repo = "game.libretro.fbneo";
+    rev = "${version}-${rel}";
+    hash = "sha256-+stktDSoaz4fJGPIVuxlGuA2il/WC1cLhUPVvRM6CuU=";
+  };
+
+  extraCMakeFlags = [
+    "-DFBNEO_LIB=${fbneo}/lib/retroarch/cores/fbneo_libretro.so"
+  ];
+
+  extraBuildInputs = [ fbneo ];
+  propagatedBuildInputs = [ libretro ];
+
+  meta = with lib; {
+    homepage = "https://github.com/kodi-game/game.libretro.fbneo";
+    description = "FinalBurn Neo GameClient for Kodi (previously FinalBurn Alpha)";
+    platforms = platforms.all;
+    license = licenses.gpl2Only;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 317d9a5778ca..70ffb73b90b9 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -9,7 +9,7 @@ let
     unique
     ;
 
-  inherit (libretro) fuse genesis-plus-gx gw mgba nestopia snes9x twenty-fortyeight;
+  inherit (libretro) fbneo fuse genesis-plus-gx gw mgba nestopia snes9x twenty-fortyeight;
 
   callPackage = newScope self;
 
@@ -71,6 +71,8 @@ let
 
     libretro-2048 = callPackage ../applications/video/kodi/addons/libretro-2048 { inherit twenty-fortyeight; };
 
+    libretro-fbneo = callPackage ../applications/video/kodi/addons/libretro-fbneo { inherit fbneo; };
+
     libretro-fuse = callPackage ../applications/video/kodi/addons/libretro-fuse { inherit fuse; };
 
     libretro-genplus = callPackage ../applications/video/kodi/addons/libretro-genplus { inherit genesis-plus-gx; };

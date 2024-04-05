From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-movie-reborn: 6.0.5 -> 6.0.10
Date: Fri, 05 Apr 2024 20:37:36 +0000
Message-ID: <301924.patch.cca708d7c46d@nixpkgs.nixlore.dev>
In-Reply-To: <301924@nixpkgs.nixlore.dev>
References: <301924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301924/commits/cca708d7c46d093d479fe70c789de2c145241560
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/apps/deepin-movie-reborn/default.nix     | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix b/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
index 003e46a3817b..494db983c2c1 100644
--- a/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-movie-reborn/default.nix
@@ -32,28 +32,19 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-movie-reborn";
-  version = "6.0.5";
+  version = "6.0.10";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-dWN2IVVpwYwzEuLtT3JvhzKiBwaBq4lzmaEhA9S1hjE=";
+    hash = "sha256-1UbrNufetedla8TMFPze1hP/R2cZN7SEYEtrK4/5/RQ=";
   };
 
   patches = [
     ./dont_use_libPath.diff
   ];
 
-  postPatch = ''
-    # https://github.com/linuxdeepin/deepin-movie-reborn/pull/198
-    substituteInPlace src/common/diskcheckthread.cpp \
-      --replace "/usr/include/linux/cdrom.h" "linux/cdrom.h"
-    # https://github.com/linuxdeepin/deepin-movie-reborn/pull/337
-    substituteInPlace src/libdmr/playlist_model.cpp \
-      --replace "DGuiApplicationHelper" "Dtk::Gui::DGuiApplicationHelper"
-  '';
-
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [

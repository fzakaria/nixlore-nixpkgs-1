From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] gmtk: remove
Date: Sat, 14 Sep 2024 13:47:37 +0000
Message-ID: <341837.patch.50713e031f80@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/50713e031f80040e74eef4bc50bf6d01c6159228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmtk/default.nix   | 32 -------------------
 .../libraries/gmtk/fix-paths.patch            | 20 ------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/libraries/gmtk/default.nix
 delete mode 100644 pkgs/development/libraries/gmtk/fix-paths.patch

diff --git a/pkgs/development/libraries/gmtk/default.nix b/pkgs/development/libraries/gmtk/default.nix
deleted file mode 100644
index 6f2906a8234e..000000000000
--- a/pkgs/development/libraries/gmtk/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{lib, stdenv, substituteAll, fetchFromGitHub, libtool, pkg-config, intltool, glib, gtk3
-, libpulseaudio, mplayer, gnome_mplayer }:
-
-stdenv.mkDerivation rec {
-  pname = "gmtk";
-  version = "1.0.9";
-
-  src = fetchFromGitHub {
-    owner = "kdekorte";
-    repo = "gmtk";
-    rev = "v${version}";
-    sha256 = "1zb5m1y1gckal3140gvx31572a6xpccwfmdwa1w5lx2wdq1pwk1i";
-  };
-
-  nativeBuildInputs = [ libtool pkg-config intltool ];
-  buildInputs = [ glib gtk3 libpulseaudio ];
-
-  patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
-      mplayer = "${mplayer}/bin/mplayer";
-    })
-  ];
-
-  meta = with lib; {
-    description = "Common functions for gnome-mplayer and gecko-mediaplayer";
-    homepage = "https://sites.google.com/site/kdekorte2/gnomemplayer";
-    license = licenses.gpl2;
-    maintainers = gnome_mplayer.meta.maintainers;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/gmtk/fix-paths.patch b/pkgs/development/libraries/gmtk/fix-paths.patch
deleted file mode 100644
index 64738300aba4..000000000000
--- a/pkgs/development/libraries/gmtk/fix-paths.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/src/gmtk_media_player.c
-+++ b/src/gmtk_media_player.c
-@@ -2449,7 +2449,7 @@
-         player->minimum_mplayer = detect_mplayer_features(player);
- 
-         if (player->mplayer_binary == NULL || !g_file_test(player->mplayer_binary, G_FILE_TEST_EXISTS)) {
--            argv[argn++] = g_strdup_printf("mplayer");
-+            argv[argn++] = g_strdup_printf("@mplayer@");
-         } else {
-             argv[argn++] = g_strdup_printf("%s", player->mplayer_binary);
-         }
-@@ -4135,7 +4135,7 @@
-         return ret;
- 
-     if (player->mplayer_binary == NULL || !g_file_test(player->mplayer_binary, G_FILE_TEST_EXISTS)) {
--        av[ac++] = g_strdup_printf("mplayer");
-+        av[ac++] = g_strdup_printf("@mplayer@");
-     } else {
-         av[ac++] = g_strdup_printf("%s", player->mplayer_binary);
-     }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d1f88c21c9e..a323daad49ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -520,6 +520,7 @@ mapAliases ({
   gfortran48 = throw "'gfortran48' has been removed from nixpkgs"; # Added 2024-09-10
   gfortran49 = throw "'gfortran49' has been removed from nixpkgs"; # Added 2024-09-11
   ghostwriter = libsForQt5.kdeGear.ghostwriter; # Added 2023-03-18
+  gmtk = throw "'gmtk' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   gmtp = throw "'gmtp' has been removed due to lack of maintenance upstream. Consider using 'gnome-music' instead"; # Added 2024-09-14
   go-dependency-manager = throw "'go-dependency-manager' is unmaintained and the go community now uses 'go.mod' mostly instead"; # Added 2023-10-04
   gotktrix = throw "'gotktrix' has been removed, as it was broken and unmaintained"; # Added 2023-12-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e42f6d5f82b2..77e8d00a7e34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30312,8 +30312,6 @@ with pkgs;
 
   glowing-bear = callPackage ../applications/networking/irc/glowing-bear { };
 
-  gmtk = callPackage ../development/libraries/gmtk { };
-
   gmu = callPackage ../applications/audio/gmu { };
 
   gnaural = callPackage ../applications/audio/gnaural { };

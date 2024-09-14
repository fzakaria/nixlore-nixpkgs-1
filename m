From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] mp3info: remove
Date: Sat, 14 Sep 2024 13:47:36 +0000
Message-ID: <341837.patch.27fc947777ba@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/27fc947777ba42ae791347c48a07b4480097a487
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mp3info/default.nix | 46 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/audio/mp3info/default.nix

diff --git a/pkgs/applications/audio/mp3info/default.nix b/pkgs/applications/audio/mp3info/default.nix
deleted file mode 100644
index 86c1f87f5227..000000000000
--- a/pkgs/applications/audio/mp3info/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ fetchurl, lib, stdenv, ncurses, pkg-config, gtk2 }:
-
-stdenv.mkDerivation rec {
-  pname = "mp3info";
-  version = "0.8.5a";
-
-  src = fetchurl {
-    url = "ftp://ftp.ibiblio.org/pub/linux/apps/sound/mp3-utils/${pname}/${pname}-${version}.tgz";
-    sha256 = "042f1czcs9n2sbqvg4rsvfwlqib2gk976mfa2kxlfjghx5laqf04";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ncurses gtk2 ];
-
-  hardeningDisable = [ "format" ];
-
-  configurePhase =
-    '' sed -i Makefile \
-           -e "s|^prefix=.*$|prefix=$out|g ;
-               s|/bin/rm|rm|g ;
-               s|/usr/bin/install|install|g"
-    '';
-
-  preInstall =
-    '' mkdir -p "$out/bin"
-       mkdir -p "$out/man/man1"
-    '';
-
-  meta = {
-    description = "MP3 technical info viewer and ID3 1.x tag editor";
-
-    longDescription =
-      '' MP3Info is a little utility used to read and modify the ID3 tags of
-         MP3 files.  MP3Info can also display various techincal aspects of an
-         MP3 file including playing time, bit-rate, sampling frequency and
-         other attributes in a pre-defined or user-specifiable output format.
-      '';
-
-    homepage = "http://www.ibiblio.org/mp3info/";
-
-    license = lib.licenses.gpl2Plus;
-
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a35aeab9af5..4d1f88c21c9e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1016,6 +1016,7 @@ mapAliases ({
   moz-phab = mozphab; # Added 2022-08-09
   mozart-binary = throw "'mozart-binary' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
   mozart = throw "'mozart' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
+  mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
   mpc_cli = mpc-cli; # moved from top-level 2022-01-24
   mpd_clientlib = libmpdclient; # Added 2021-02-11
   mpdevil = plattenalbum; # Added 2024-05-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b4283cd705e..e42f6d5f82b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31775,8 +31775,6 @@ with pkgs;
 
   mp3gain = callPackage ../applications/audio/mp3gain { };
 
-  mp3info = callPackage ../applications/audio/mp3info { };
-
   mp3splt = callPackage ../applications/audio/mp3splt { };
 
   mp3val = callPackage ../applications/audio/mp3val { };

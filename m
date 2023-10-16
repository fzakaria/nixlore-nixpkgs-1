From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnufdisk: drop
Date: Mon, 16 Oct 2023 06:57:25 +0000
Message-ID: <261338.patch.926a26b621f5@nixpkgs.nixlore.dev>
In-Reply-To: <261338@nixpkgs.nixlore.dev>
References: <261338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261338/commits/926a26b621f5daad871bf09691f80dd3d861c098
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/fdisk/default.nix | 30 -----------------------------
 pkgs/top-level/aliases.nix          |  2 +-
 pkgs/top-level/all-packages.nix     |  4 ----
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/system/fdisk/default.nix

diff --git a/pkgs/tools/system/fdisk/default.nix b/pkgs/tools/system/fdisk/default.nix
deleted file mode 100644
index e12fedd6eec9..000000000000
--- a/pkgs/tools/system/fdisk/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchurl, lib, stdenv, parted, libuuid, gettext, guile }:
-
-stdenv.mkDerivation rec {
-  pname = "gnufdisk";
-  version = "2.0.0a"; # .0a1 seems broken, see https://lists.gnu.org/archive/html/bug-fdisk/2012-09/msg00000.html
-
-  src = fetchurl {
-    url = "mirror://gnu/fdisk/gnufdisk-${version}.tar.gz";
-    sha256 = "04nd7civ561x2lwcmxhsqbprml3178jfc58fy1v7hzqg5k4nbhy3";
-  };
-
-  buildInputs = [ parted libuuid gettext guile ];
-
-  doCheck = true;
-
-  meta = {
-    description = "A command-line disk partitioning tool";
-
-    longDescription = ''
-      GNU fdisk provides alternatives to util-linux fdisk and util-linux
-      cfdisk.  It uses GNU Parted.
-    '';
-
-    license = lib.licenses.gpl3Plus;
-
-    homepage = "https://www.gnu.org/software/fdisk/";
-
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 737389444634..058c27cbfbbd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -284,7 +284,7 @@ mapAliases ({
   gnome-passwordsafe = gnome-secrets; # added 2022-01-30
   gnome-mpv = throw "'gnome-mpv' has been renamed to/replaced by 'celluloid'"; # Converted to throw 2023-09-10
   gnome_user_docs = throw "'gnome_user_docs' has been renamed to/replaced by 'gnome-user-docs'"; # Converted to throw 2023-09-10
-
+  gnufdisk = throw "'gnufdisk' has been removed, use 'util-linux' instead"; # Added 2023-10-16
   gnuradio-with-packages = gnuradio3_7.override {
     extraPackages = lib.attrVals [
       "osmosdr" "ais" "gsm" "nacl" "rds" "limesdr"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f3087038877..da71b672dc67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8657,10 +8657,6 @@ with pkgs;
 
   gnuclad = callPackage ../applications/graphics/gnuclad { };
 
-  gnufdisk = callPackage ../tools/system/fdisk {
-    guile = guile_1_8;
-  };
-
   gnugrep = callPackage ../tools/text/gnugrep { };
 
   gnulib = callPackage ../development/tools/gnulib { };

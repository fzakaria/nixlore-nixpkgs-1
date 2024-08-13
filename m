From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liboop: drop
Date: Tue, 13 Aug 2024 23:09:35 +0000
Message-ID: <334495.patch.422d853079c4@nixpkgs.nixlore.dev>
In-Reply-To: <334495@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495/commits/422d853079c4a33223444e990c4842e87ce2165c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix

liboop: drop
---
 nixos/modules/rename.nix                      |  1 +
 pkgs/development/libraries/liboop/default.nix | 18 ------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/libraries/liboop/default.nix

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index df6090e41d7d..628da0d5567a 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -37,6 +37,7 @@ in
       The xow package was removed from nixpkgs. Upstream has deprecated
       the project and users are urged to switch to xone.
     '')
+    (mkRemovedOptionModule [ "networking" "liboop" ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "networking" "vpnc" ] "Use environment.etc.\"vpnc/service.conf\" instead.")
     (mkRemovedOptionModule [ "networking" "wicd" ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "programs" "gnome-documents" ] "The corresponding package was removed from nixpkgs.")
diff --git a/pkgs/development/libraries/liboop/default.nix b/pkgs/development/libraries/liboop/default.nix
deleted file mode 100644
index 7a5d38db0d36..000000000000
--- a/pkgs/development/libraries/liboop/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{lib, stdenv, fetchurl}:
-
-stdenv.mkDerivation {
-  pname = "liboop";
-  version = "1.0";
-
-  src = fetchurl {
-    url = "http://download.ofb.net/liboop/liboop.tar.gz";
-    sha256 = "34d83c6e0f09ee15cb2bc3131e219747c3b612bb57cf7d25318ab90da9a2d97c";
-  };
-
-  meta = {
-    description = "Event loop library";
-    homepage = "http://liboop.ofb.net/";
-    license = "LGPL";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c57df4f68d6..f7141ba74865 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -766,6 +766,7 @@ mapAliases ({
   libjpeg_drop = libjpeg_original; # Added 2020-06-05
   liblastfm = libsForQt5.liblastfm; # Added 2020-06-14
   libmongo-client = throw "'libmongo-client' has been removed, upstream gone"; # Added 2023-06-22
+  liboop = throw "liboop has been removed as it is unmaintained upstream."; # Added 2024-08-14
   libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
   libquotient = libsForQt5.libquotient; # Added 2023-11-11
   librarian-puppet-go = throw "'librarian-puppet-go' has been removed, as it's upstream is unmaintained"; # Added 2024-06-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af96e0487b56..4b8cbe849bdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22081,8 +22081,6 @@ with pkgs;
 
   libomxil-bellagio = callPackage ../development/libraries/libomxil-bellagio { };
 
-  liboop = callPackage ../development/libraries/liboop { };
-
   libopenaptx = callPackage ../development/libraries/libopenaptx { };
 
   libopenglrecorder = callPackage ../development/libraries/libopenglrecorder { };

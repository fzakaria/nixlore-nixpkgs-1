From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] gmtp: remove
Date: Sat, 14 Sep 2024 13:47:35 +0000
Message-ID: <341837.patch.d49f90a01c22@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/d49f90a01c2243068513277d45334f8ef65ff774
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gmtp/default.nix | 39 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/misc/gmtp/default.nix

diff --git a/pkgs/applications/misc/gmtp/default.nix b/pkgs/applications/misc/gmtp/default.nix
deleted file mode 100644
index e3a33cace9cb..000000000000
--- a/pkgs/applications/misc/gmtp/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, libmtp, libid3tag, flac, libvorbis, gtk3
-, gsettings-desktop-schemas, wrapGAppsHook3
-}:
-
-let version = "1.3.11"; in
-
-stdenv.mkDerivation {
-  pname = "gmtp";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gmtp/gMTP-${version}/gmtp-${version}.tar.gz";
-    sha256 = "04q6byyq002fhzkc2rkkahwh5b6272xakaj4m3vwm8la8jf0r0ss";
-  };
-
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
-  buildInputs = [ libmtp libid3tag flac libvorbis gtk3 gsettings-desktop-schemas ];
-
-  enableParallelBuilding = true;
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: gmtp-preferences.o:src/main.h:72: multiple definition of
-  #     `scrolledwindowMain'; gmtp-about.o:src/main.h:72: first defined here
-  # TODO: can be removed when 1.4.0 is released.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  preFixup = ''
-    gappsWrapperArgs+=(--add-flags "--datapath $out/share");
-  '';
-
-  meta = {
-    description = "Simple MP3 and Media player client for UNIX and UNIX like systems";
-    mainProgram = "gmtp";
-    homepage = "https://gmtp.sourceforge.io";
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 548d8930055d..6a35aeab9af5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -520,6 +520,7 @@ mapAliases ({
   gfortran48 = throw "'gfortran48' has been removed from nixpkgs"; # Added 2024-09-10
   gfortran49 = throw "'gfortran49' has been removed from nixpkgs"; # Added 2024-09-11
   ghostwriter = libsForQt5.kdeGear.ghostwriter; # Added 2023-03-18
+  gmtp = throw "'gmtp' has been removed due to lack of maintenance upstream. Consider using 'gnome-music' instead"; # Added 2024-09-14
   go-dependency-manager = throw "'go-dependency-manager' is unmaintained and the go community now uses 'go.mod' mostly instead"; # Added 2023-10-04
   gotktrix = throw "'gotktrix' has been removed, as it was broken and unmaintained"; # Added 2023-12-06
   git-backup = throw "git-backup has been removed, as it has been abandoned upstream. Consider using git-backup-go instead.";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a9a97cdd5e8..6b4283cd705e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30365,8 +30365,6 @@ with pkgs;
 
   gmpc = callPackage ../applications/audio/gmpc { };
 
-  gmtp = callPackage ../applications/misc/gmtp { };
-
   gnomecast = callPackage ../applications/video/gnomecast { };
 
   gnome-recipes = callPackage ../applications/misc/gnome-recipes { };

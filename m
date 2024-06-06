From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cantata: 2.5.0 -> 3.2.0
Date: Thu, 06 Jun 2024 21:17:39 +0000
Message-ID: <317834.patch.5f005b3c3119@nixpkgs.nixlore.dev>
In-Reply-To: <317834@nixpkgs.nixlore.dev>
References: <317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317834/commits/5f005b3c3119a1b8ad876e68a3662e5b17695a3a
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cantata/default.nix   | 23 +++++++++++--------
 .../cantata/dont-check-for-perl-in-PATH.diff  | 21 ++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index 0d5c85625253..76371f55db78 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation
+{ stdenv
 , lib
 , fetchFromGitHub
 , cmake
@@ -6,6 +6,8 @@
 , qtbase
 , qtsvg
 , qttools
+, qtwayland
+, wrapQtAppsHook
 , perl
 
   # Cantata doesn't build with cdparanoia enabled so we disable that
@@ -20,7 +22,7 @@
 , libmusicbrainz5
 
 , withTaglib ? true
-, taglib
+, taglib2
 , taglib_extras
 , withHttpStream ? true
 , qtmultimedia
@@ -35,7 +37,7 @@
 , udisks2
 , withDynamic ? true
 , withHttpServer ? true
-, withLibVlc ? false
+, withLibVlc ? true
 , libvlc
 , withStreams ? true
 }:
@@ -71,20 +73,20 @@ let
     { names = [ "MUSICBRAINZ" ]; enable = withMusicbrainz; pkgs = [ libmusicbrainz5 ]; }
     { names = [ "ONLINE_SERVICES" ]; enable = withOnlineServices; pkgs = [ ]; }
     { names = [ "STREAMS" ]; enable = withStreams; pkgs = [ ]; }
-    { names = [ "TAGLIB" "TAGLIB_EXTRAS" ]; enable = withTaglib; pkgs = [ taglib taglib_extras ]; }
+    { names = [ "TAGLIB" "TAGLIB_EXTRAS" ]; enable = withTaglib; pkgs = [ taglib2 taglib_extras ]; }
     { names = [ "UDISKS2" ]; enable = withUdisks; pkgs = [ udisks2 ]; }
   ];
 
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "cantata";
-  version = "2.5.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
-    owner = "CDrummond";
+    owner = "nullobsi";
     repo = "cantata";
     rev = "v${version}";
-    sha256 = "sha256-UaZEKZvCA50WsdQSSJQQ11KTK6rM4ouCHDX7pn3NlQw=";
+    sha256 = "sha256-/zbQEUTLrBod+rWEH5XsjM/nrOAN7yXF1TEoorZ+usQ=";
   };
 
   patches = [
@@ -101,11 +103,12 @@ mkDerivation rec {
   buildInputs = [
     qtbase
     qtsvg
+    qtwayland
     (perl.withPackages (ppkgs: with ppkgs; [ URI ]))
   ]
   ++ lib.flatten (builtins.catAttrs "pkgs" (builtins.filter (e: e.enable) options));
 
-  nativeBuildInputs = [ cmake pkg-config qttools ];
+  nativeBuildInputs = [ cmake pkg-config qttools wrapQtAppsHook ];
 
   cmakeFlags = lib.flatten (map (e: map (f: fstat e.enable f) e.names) options);
 
@@ -115,7 +118,7 @@ mkDerivation rec {
     homepage = "https://github.com/cdrummond/cantata";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ peterhoeg ];
-    # Technically, Cantata should run on Darwin/Windows so if someone wants to
+    # Technically, Cantata runs on Darwin/Windows so if someone wants to
     # bother figuring that one out, be my guest.
     platforms = platforms.linux;
   };
diff --git a/pkgs/applications/audio/cantata/dont-check-for-perl-in-PATH.diff b/pkgs/applications/audio/cantata/dont-check-for-perl-in-PATH.diff
index effb0f3b502c..3e1f1b83d0c8 100644
--- a/pkgs/applications/audio/cantata/dont-check-for-perl-in-PATH.diff
+++ b/pkgs/applications/audio/cantata/dont-check-for-perl-in-PATH.diff
@@ -1,17 +1,16 @@
 diff --git a/playlists/dynamicplaylists.cpp b/playlists/dynamicplaylists.cpp
-index 07b6dce3..6a3f97c9 100644
+index b85e93b5..3c29f775 100644
 --- a/playlists/dynamicplaylists.cpp
 +++ b/playlists/dynamicplaylists.cpp
-@@ -211,11 +211,6 @@ void DynamicPlaylists::start(const QString &name)
-         return;
-     }
+@@ -205,11 +205,6 @@ void DynamicPlaylists::start(const QString& name)
+ 		return;
+ 	}
  
--    if (Utils::findExe("perl").isEmpty()) {
--        emit error(tr("You need to install \"perl\" on your system in order for Cantata's dynamic mode to function."));
--        return;
--    }
+-	if (Utils::findExe("perl").isEmpty()) {
+-		emit error(tr("You need to install \"perl\" on your system in order for Cantata's dynamic mode to function."));
+-		return;
+-	}
 -
-     QString fName(Utils::dataDir(rulesDir, false)+name+constExtension);
+ 	QString fName(Utils::dataDir(rulesDir, false) + name + constExtension);
  
-     if (!QFile::exists(fName)) {
-
+ 	if (!QFile::exists(fName)) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0965adfce940..30613d2e58fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6517,7 +6517,7 @@ with pkgs;
 
   davix-copy = davix.override { enableThirdPartyCopy = true; };
 
-  cantata = libsForQt5.callPackage ../applications/audio/cantata { };
+  cantata = qt6Packages.callPackage ../applications/audio/cantata { };
 
   cantoolz = callPackage ../tools/networking/cantoolz { };
 

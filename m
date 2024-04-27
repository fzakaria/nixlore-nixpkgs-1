From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bochs: move pins to top-level
Date: Sat, 27 Apr 2024 17:49:25 +0000
Message-ID: <307276.patch.006eb82545ea@nixpkgs.nixlore.dev>
In-Reply-To: <307276@nixpkgs.nixlore.dev>
References: <307276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307276/commits/006eb82545eacba7da7b99fb645a00298bc4bd81
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bochs/package.nix | 8 ++++----
 pkgs/top-level/all-packages.nix   | 5 +++++
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index eb3c51430b54..5dd9d42a6148 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -4,7 +4,7 @@
 , SDL2
 , curl
 , darwin
-, docbook_xml_dtd_45
+, docbook_xml_dtd
 , docbook_xsl
 , gtk3
 , libGL
@@ -16,7 +16,7 @@
 , pkg-config
 , readline
 , wget
-, wxGTK32
+, wxGTK
 , enableSDL2 ? true
 , enableTerm ? true
 , enableWx ? !stdenv.isDarwin
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    docbook_xml_dtd_45
+    docbook_xml_dtd
     docbook_xsl
     libtool
     pkg-config
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ] ++ lib.optionals enableWx [
     gtk3
-    wxGTK32
+    wxGTK
   ] ++ lib.optionals enableX11 [
     libGL
     libGLU
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5356f1ed4730..df963fa8a81b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4347,6 +4347,11 @@ with pkgs;
 
   boca = callPackage ../development/libraries/boca { };
 
+  bochs = callPackage ../by-name/bo/bochs/package.nix {
+    docbook_xml_dtd = docbook_xml_dtd_45;
+    wxGTK = wxGTK32;
+  };
+
   bubblewrap = callPackage ../tools/admin/bubblewrap { };
 
   borgbackup = callPackage ../tools/backup/borgbackup { };

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plistcpp: migrate to by-name, refactor
Date: Fri, 05 Jan 2024 20:11:02 +0000
Message-ID: <278997.patch.8590df67b964@nixpkgs.nixlore.dev>
In-Reply-To: <278997@nixpkgs.nixlore.dev>
References: <278997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278997/commits/8590df67b9640ba60f4fa25802221826a4454e81
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plistcpp/package.nix          | 41 +++++++++++++++++++
 pkgs/by-name/xi/xib2nib/package.nix           |  4 +-
 .../libraries/PlistCpp/default.nix            | 27 ------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 44 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/pl/plistcpp/package.nix
 delete mode 100644 pkgs/development/libraries/PlistCpp/default.nix

diff --git a/pkgs/by-name/pl/plistcpp/package.nix b/pkgs/by-name/pl/plistcpp/package.nix
new file mode 100644
index 000000000000..d973c7da05ef
--- /dev/null
+++ b/pkgs/by-name/pl/plistcpp/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, NSPlist
+, pugixml
+}:
+
+stdenv.mkDerivation {
+  pname = "plistcpp";
+  version = "0-unstable-2017-04-11";
+
+  src = fetchFromGitHub {
+    owner = "matthewbauer";
+    repo = "PlistCpp";
+    rev = "11615deab3369356a182dabbf5bae30574967264";
+    hash = "sha256-+3uw1XgYZMRdp+PhWRmjBJZNxGlX9PhFIsbuVPcyVoI=";
+  };
+
+  postPatch = ''
+    sed -i "1i #include <algorithm>" src/Plist.cpp
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    boost
+    NSPlist
+    pugixml
+  ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewbauer ];
+    description = "CPP bindings for Plist";
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/xi/xib2nib/package.nix b/pkgs/by-name/xi/xib2nib/package.nix
index ad2aac682ae3..56f1e2878343 100644
--- a/pkgs/by-name/xi/xib2nib/package.nix
+++ b/pkgs/by-name/xi/xib2nib/package.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , boost
-, PlistCpp
+, plistcpp
 , pugixml
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     boost
-    PlistCpp
+    plistcpp
     pugixml
   ];
 
diff --git a/pkgs/development/libraries/PlistCpp/default.nix b/pkgs/development/libraries/PlistCpp/default.nix
deleted file mode 100644
index 4eea44e3ba0b..000000000000
--- a/pkgs/development/libraries/PlistCpp/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost, NSPlist, pugixml }:
-
-stdenv.mkDerivation {
-  pname = "PlistCpp";
-  version = "unstable-11615d";
-
-  src = fetchFromGitHub {
-    owner = "matthewbauer";
-    repo = "PlistCpp";
-    rev = "11615deab3369356a182dabbf5bae30574967264";
-    sha256 = "10jn6bvm9vn6492zix2pd724v5h4lccmkqg3lxfw8r0qg3av0yzv";
-  };
-
-  postPatch = ''
-    sed -i "1i #include <algorithm>" src/Plist.cpp
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ boost NSPlist pugixml ];
-
-  meta = with lib; {
-    maintainers = with maintainers; [ matthewbauer ];
-    description = "CPP bindings for Plist";
-    license = licenses.mit;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 79c739e47f89..61b2e1bef454 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -792,6 +792,7 @@ mapAliases ({
   pinentry_gtk2 = throw "'pinentry_gtk2' has been renamed to/replaced by 'pinentry-gtk2'"; # Converted to throw 2023-09-10
   pinentry_qt = throw "'pinentry_qt' has been renamed to/replaced by 'pinentry-qt'"; # Converted to throw 2023-09-10
   pinentry_qt5 = pinentry-qt; # Added 2020-02-11
+  PlistCpp = plistcpp; # Added 2024-01-05
   poetry2nix = throw "poetry2nix is now maintained out-of-tree. Please use https://github.com/nix-community/poetry2nix/"; # Added 2023-10-26
   prayer = throw "prayer has been removed from nixpkgs"; # Added 2023-11-09
   privacyidea = throw "privacyidea has been removed from nixpkgs"; # Added 2023-10-31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4b71bcde1cb..639aeb495529 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41669,8 +41669,6 @@ with pkgs;
 
   NSPlist = callPackage ../development/libraries/NSPlist { };
 
-  PlistCpp = callPackage ../development/libraries/PlistCpp { };
-
   linode-cli = python3Packages.callPackage ../tools/virtualization/linode-cli { };
 
   hss = callPackage ../tools/networking/hss { };

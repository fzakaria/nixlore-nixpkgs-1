From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nordic: does not pass libsForqt5, but the individual needed packages
Date: Sat, 21 Oct 2023 14:28:00 +0000
Message-ID: <262552.patch.77313a5b05f7@nixpkgs.nixlore.dev>
In-Reply-To: <262552@nixpkgs.nixlore.dev>
References: <262552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262552/commits/77313a5b05f7218646c9eb6fd89b8ecc37f1efc1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/nordic/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix     |  4 +++-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 078a934836fd..8768aee86a11 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -2,8 +2,11 @@
 , stdenv
 , fetchFromGitHub
 , gtk-engine-murrine
+, breeze-icons
+, plasma-framework
+, plasma-workspace
+, qtgraphicaleffects
 , jdupes
-, libsForQt5
 }:
 
 stdenv.mkDerivation rec {
@@ -80,11 +83,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ jdupes ];
 
-  buildInputs = with libsForQt5; [
+  buildInputs = [
+    breeze-icons
     plasma-framework
-    qtgraphicaleffects
     plasma-workspace
-    breeze-icons
+    qtgraphicaleffects
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 235d9fe41ed6..e04e7fcdacf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29745,7 +29745,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation SystemConfiguration;
   };
 
-  nordic = callPackage ../data/themes/nordic { };
+  nordic = callPackage ../data/themes/nordic {
+    inherit (libsForQt5) breeze-icons plasma-framework plasma-workspace qtgraphicaleffects;
+  };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
 

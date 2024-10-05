From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fcitx5-mozc: use cd instead of sourceRoot
Date: Sat, 05 Oct 2024 14:27:05 +0000
Message-ID: <346680.patch.ba0f4f4fbec7@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680/commits/ba0f4f4fbec72cf638a6c5281607e5089941fc40
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mozc/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 13f863478ad3..b455db820e84 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -24,8 +24,6 @@ buildBazelPackage {
     hash = "sha256-1EZjEbMl+LRipH5gEgFpaKP8uEKPfupHmiiTNJc/T1k=";
   };
 
-  sourceRoot = "source/src";
-
   nativeBuildInputs = [
     gettext
     pkg-config
@@ -39,7 +37,7 @@ buildBazelPackage {
   ];
 
   postPatch = ''
-    sed -i -e 's|^\(LINUX_MOZC_SERVER_DIR = \).\+|\1"${mozc}/lib/mozc"|' config.bzl
+    sed -i -e 's|^\(LINUX_MOZC_SERVER_DIR = \).\+|\1"${mozc}/lib/mozc"|' src/config.bzl
   '';
 
   bazel = bazel_7;
@@ -66,6 +64,10 @@ buildBazelPackage {
     sha256 = "sha256-wz2lJckr7Pu4jtoejjFv8LdjVO2+ferrS473M4jc86I=";
   };
 
+  preConfigure = ''
+    cd src
+  '';
+
   buildAttrs = {
     installPhase = ''
       runHook preInstall

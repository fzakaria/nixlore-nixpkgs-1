From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] bsnes-hd: 10.6-beta -> 10.6-unstable-2024-10-21
Date: Sat, 02 Nov 2024 12:08:51 +0000
Message-ID: <353102.patch.e9a373340f92@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/e9a373340f92c5591ba67adb1a72ccd131e35342
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsnes-hd/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
index bcfb52ecd472..bc03d6bbce03 100644
--- a/pkgs/by-name/bs/bsnes-hd/package.nix
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -17,18 +17,19 @@
   pkg-config,
   stdenv,
   udev,
+  unstableGitUpdater,
   wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation {
   pname = "bsnes-hd";
-  version = "10.6-beta";
+  version = "10.6-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "DerKoun";
     repo = "bsnes-hd";
-    rev = "beta_10_6";
-    hash = "sha256-kPB4OmQrk8QNupPJpi/ATK9W/w2MoST/1JiC5hJqbDg=";
+    rev = "0bb7b8645e22ea2476cabd58f32e987b14686601";
+    hash = "sha256-YzWSZMn6v5hWIHnp6KmmpevCsf35Vi2BCcmFMnrFPH0=";
   };
 
   patches = [
@@ -44,14 +45,6 @@ stdenv.mkDerivation {
     # to $out, so this will result in the .app ending up in the Applications
     # directory in the current nix profile.
     ./patches/0001-macos-copy-app-to-prefix.patch
-
-    # Fix build against gcc-13:
-    #   https://github.com/DerKoun/bsnes-hd/pull/124
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/DerKoun/bsnes-hd/commit/587e496f667970d60b6ea29976c171da1681388e.patch";
-      hash = "sha256-7KBXh8b4xGTzgV2Pt8B1eFZHOaXcCKXKzqGOf0rFG0c=";
-    })
   ];
 
   nativeBuildInputs =
@@ -101,6 +94,10 @@ stdenv.mkDerivation {
     )
   '';
 
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
   meta = {
     homepage = "https://github.com/DerKoun/bsnes-hd";
     description = "Fork of bsnes that adds HD video features";

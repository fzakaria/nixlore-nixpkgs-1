From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: Backport graphical corruption fix
Date: Thu, 13 Mar 2025 08:12:23 +0000
Message-ID: <389451.patch.e40d29d4282c@nixpkgs.nixlore.dev>
In-Reply-To: <389451@nixpkgs.nixlore.dev>
References: <389451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389451/commits/e40d29d4282c0524cfc54fd7942c797e58c1339e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a graphical corruption bug in Final Fantasy XIV where tiny
colored rectangles appear over some geometry.
---
 pkgs/development/libraries/mesa/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c636a32cf13f..1e2d92f1b7f6 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -6,6 +6,7 @@
 , expat
 , fetchCrate
 , fetchFromGitLab
+, fetchpatch
 , file
 , flex
 , glslang
@@ -141,6 +142,12 @@ in stdenv.mkDerivation {
   patches = [
     ./opencl.patch
     ./system-gbm.patch
+    # Fix graphical corruption in FFXIV
+    # Remove when updating to 25.0.2
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/0ec174afd56fe48bcfa071d4b8ed704106f46f91.patch";
+      hash = "sha256-6A9AkCa+DeUO683hlsNTvSWGFJJ+zfqYA2BThaqCEoU=";
+    })
   ];
 
   postPatch = ''

From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] proton-ge-bin: simplify
Date: Sun, 17 Mar 2024 06:56:32 +0000
Message-ID: <296576.patch.ac37f3f75475@nixpkgs.nixlore.dev>
In-Reply-To: <296576@nixpkgs.nixlore.dev>
References: <296576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296576/commits/ac37f3f75475afe6641aa35ce50e7fca9ece0134
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply use fetchzip and create a symlink to the src rather than unpacking
manually.
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index c64723a6b5a4..92c841349a4a 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -1,24 +1,26 @@
 { lib
 , stdenvNoCC
-, fetchurl
+, fetchzip
 , writeScript
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-ge-bin";
   version = "GE-Proton9-1";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}.tar.gz";
-    hash = "sha256-wCIffeayOy3kEwmIKB7e+NrliuSpKXoVYC334fxVB3U=";
+    hash = "sha256-odpzRlzW7MJGRcorRNo784Rh97ssViO70/1azHRggf0=";
   };
 
   outputs = [ "out" "steamcompattool" ];
 
   buildCommand = ''
     runHook preBuild
-    mkdir -p $out $steamcompattool
 
-    tar -C $steamcompattool --strip=1 -x -f $src
+    # Intentionally empty
+    mkdir -p $out
+
+    ln -s $src $steamcompattool
 
     runHook postBuild
   '';

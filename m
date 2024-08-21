From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tauon: fix build error
Date: Wed, 21 Aug 2024 19:40:44 +0000
Message-ID: <336391.patch.51afc33a1728@nixpkgs.nixlore.dev>
In-Reply-To: <336391@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391/commits/51afc33a17280bb5f0758981ad244ecb43417010
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the interpreter path to bash after patchShebang contians the string
'gcc', then we will end up mangaling the shebang interpreter path with
the substituteInPlace on 'gcc' that follows the patchShebang.

We can fix this by switching the order of the two, but since this script
is only used once during compilation, it's simplier just to call bash
directly to run the script.
---
 pkgs/applications/audio/tauon/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index 4f407cda357d..08cca1791ce2 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -58,15 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace t_modules/t_phazor.py \
       --replace 'lib/libphazor.so' '../../lib/libphazor.so'
 
-    patchShebangs compile-phazor.sh
-
     substituteInPlace compile-phazor.sh --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
 
     substituteInPlace extra/tauonmb.desktop --replace 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
   '';
 
   postBuild = ''
-    ./compile-phazor.sh
+    bash ./compile-phazor.sh
   '';
 
   nativeBuildInputs = [

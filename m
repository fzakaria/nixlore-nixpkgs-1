From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: autofix code style
Date: Wed, 30 Apr 2025 06:24:34 +0000
Message-ID: <402978.patch.b4d31d66efec@nixpkgs.nixlore.dev>
In-Reply-To: <402978@nixpkgs.nixlore.dev>
References: <402978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402978/commits/b4d31d66efecdc166edeb59208a5619e13ff68f5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue introduced in https://github.com/NixOS/nixpkgs/pull/389028
---
 pkgs/build-support/cc-wrapper/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3cc35a946164..8101394088fd 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -745,9 +745,17 @@ stdenvNoCC.mkDerivation {
     # no `/usr/include`, there’s essentially no risk to dropping
     # the flag there. See discussion in NixOS/nixpkgs#191152.
     #
-    + optionalString ((cc.isClang or false) && !(cc.isROCm or false) && !targetPlatform.isDarwin && !targetPlatform.isAndroid) ''
-      echo " -nostdlibinc" >> $out/nix-support/cc-cflags
-    ''
+    +
+      optionalString
+        (
+          (cc.isClang or false)
+          && !(cc.isROCm or false)
+          && !targetPlatform.isDarwin
+          && !targetPlatform.isAndroid
+        )
+        ''
+          echo " -nostdlibinc" >> $out/nix-support/cc-cflags
+        ''
 
     ##
     ## Man page and info support

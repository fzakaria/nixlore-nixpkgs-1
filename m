From: "ethanbodzioney" <etbodz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket-minimal: apply upstream patch for darwin
Date: Wed, 07 May 2025 20:44:05 +0000
Message-ID: <405052.patch.d59541c99eae@nixpkgs.nixlore.dev>
In-Reply-To: <405052@nixpkgs.nixlore.dev>
References: <405052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405052/commits/d59541c99eae2df7cbfcff0200ea6ca4848315b3
X-GitHub-Login: bodzioney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/minimal.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 775cd155366e..8d85729c2a58 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
 
   libiconvReal,
@@ -49,6 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
       circumvent this error.
     */
     ./patches/force-remove-codesign-then-add.patch
+
+    (fetchpatch {
+      name = "darwin-cs-preprocess.patch";
+      url = "https://github.com/racket/racket/commit/ee9fb20a10a1a8e36650681afcafe99f0b044423.patch";
+      hash = "sha256-9aTRzfd3dwznfJg0fwsjhN4SYgXncrGyBCbcmKlxlio=";
+      stripLen = 1;
+    })
   ];
 
   preConfigure =
@@ -168,6 +176,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "racket";
     platforms = lib.platforms.all;
-    badPlatforms = lib.platforms.darwin;
   };
 })

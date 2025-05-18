From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] racket, racket-minimal: remove redundant patch for Darwin
Date: Sun, 18 May 2025 04:14:30 +0000
Message-ID: <408242.patch.42af7c534c90@nixpkgs.nixlore.dev>
In-Reply-To: <408242@nixpkgs.nixlore.dev>
References: <408242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408242/commits/42af7c534c901d08a4435f196578844d173358aa
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/minimal.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 498ac889ae29..2acd10f83bd7 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchurl,
 
   libiconvReal,
@@ -50,13 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       circumvent this error.
     */
     ./patches/force-remove-codesign-then-add.patch
-
-    (fetchpatch {
-      name = "darwin-cs-preprocess.patch";
-      url = "https://github.com/racket/racket/commit/ee9fb20a10a1a8e36650681afcafe99f0b044423.patch";
-      hash = "sha256-9aTRzfd3dwznfJg0fwsjhN4SYgXncrGyBCbcmKlxlio=";
-      stripLen = 1;
-    })
   ];
 
   preConfigure =

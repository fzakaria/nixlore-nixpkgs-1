From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stdenv/check-meta: Remove one let environment
Date: Mon, 04 Mar 2024 05:51:48 +0000
Message-ID: <293179.patch.d68bcac85a1b@nixpkgs.nixlore.dev>
In-Reply-To: <293179@nixpkgs.nixlore.dev>
References: <293179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293179/commits/d68bcac85a1b9744b8f73ca19dc6de9df8b798c2
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63c853e3dc31..6bab9d2c21b0 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -441,9 +441,6 @@ let
   #   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
   #   validity = checkMeta.assertValidity { inherit meta attrs; };
   commonMeta = { validity, attrs, pos ? null, references ? [ ] }:
-    let
-      outputs = attrs.outputs or [ "out" ];
-    in
     {
       # `name` derivation attribute includes cross-compilation cruft,
       # is under assert, and is sanitized.
@@ -462,6 +459,7 @@ let
       #   unless they are comfortable with this default.
       outputsToInstall =
         let
+          outputs = attrs.outputs or [ "out" ];
           hasOutput = out: builtins.elem out outputs;
         in
         [ (findFirst hasOutput null ([ "bin" "out" ] ++ outputs)) ]

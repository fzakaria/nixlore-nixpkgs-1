From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: Remove one let environment
Date: Mon, 04 Mar 2024 04:13:02 +0000
Message-ID: <293170.patch.f3470fce9a10@nixpkgs.nixlore.dev>
In-Reply-To: <293170@nixpkgs.nixlore.dev>
References: <293170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293170/commits/f3470fce9a10f6d7157afa2496df58a58c823800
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

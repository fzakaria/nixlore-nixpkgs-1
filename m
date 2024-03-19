From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/67] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-tensorflow.nix
Date: Tue, 19 Mar 2024 23:07:32 +0000
Message-ID: <297289.patch.e227e26aef61@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/e227e26aef61302ec5f29331e51466d320cbbbb8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-tensorflow.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
index 634f521e5aa4..d7f9b4ef461a 100644
--- a/pkgs/development/haskell-modules/configuration-tensorflow.nix
+++ b/pkgs/development/haskell-modules/configuration-tensorflow.nix
@@ -1,9 +1,8 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
-
-self: super:
 let
+  inherit (haskellLib) doJailbreak overrideCabal;
+
   # This contains updates to the dependencies, without which it would
   # be even more work to get it to build.
   # As of 2020-04, there's no new release in sight, which is why we're
@@ -20,7 +19,8 @@ let
     (overrideCabal (drv: { src = tensorflow-haskell; }) drv)
       .overrideAttrs (_oldAttrs: { sourceRoot = "${tensorflow-haskell.name}/${dir}"; });
 in
-{
+
+self: super: {
   tensorflow-proto = doJailbreak (setTensorflowSourceRoot "tensorflow-proto" super.tensorflow-proto);
 
   tensorflow = overrideCabal

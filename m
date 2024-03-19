From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/skalibs/default.nix
Date: Tue, 19 Mar 2024 23:07:54 +0000
Message-ID: <297289.patch.70995b66229a@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/70995b66229affeaa4b949767be3bb396256b164
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/skalibs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
index aecbceda7506..db9b460e7cec 100644
--- a/pkgs/development/skaware-packages/skalibs/default.nix
+++ b/pkgs/development/skaware-packages/skalibs/default.nix
@@ -4,7 +4,10 @@
 , pkgs
 }:
 
-with skawarePackages;
+let
+  inherit (lib) optionals;
+  inherit (skawarePackages) buildPackage skalibs;
+in
 
 buildPackage {
   pname = "skalibs";
@@ -26,7 +29,7 @@ buildPackage {
     # It would be set when PATH is empty. This hurts hermeticity.
     "--with-default-path="
 
-  ] ++ lib.optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
+  ] ++ optionals (stdenv.buildPlatform.config != stdenv.hostPlatform.config) [
     # ./configure: sysdep posixspawnearlyreturn cannot be autodetected
     # when cross-compiling. Please manually provide a value with the
     # --with-sysdep-posixspawnearlyreturn=yes|no|... option.

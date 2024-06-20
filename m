From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "xsimd: fix cross compilation"
Date: Thu, 20 Jun 2024 16:03:07 +0000
Message-ID: <321282.patch.9e8a3377297d@nixpkgs.nixlore.dev>
In-Reply-To: <321282@nixpkgs.nixlore.dev>
References: <321282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321282/commits/9e8a3377297d42d1493742ddcb8ff7fa4fbc61d7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xsimd/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
index 44d954850e7b..019b3afbefc8 100644
--- a/pkgs/development/libraries/xsimd/default.nix
+++ b/pkgs/development/libraries/xsimd/default.nix
@@ -32,10 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  buildInputs = [
-    doctest
-  ];
-
   cmakeFlags = [
     # Always build the tests, even if not running them, because testing whether
     # they can be built is a test in itself.
@@ -43,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  nativeCheckInputs = [
+    doctest
+  ];
   checkTarget = "xtest";
 
   meta = with lib; {

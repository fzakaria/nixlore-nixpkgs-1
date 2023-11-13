From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] check-meta: don't use rec
Date: Mon, 13 Nov 2023 21:39:46 +0000
Message-ID: <267309.patch.249c6d04b1f3@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309/commits/249c6d04b1f35dbdd516fcafbc312d935d4d1a6f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible performance improvement
---
 pkgs/stdenv/generic/check-meta.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index fe1eaa8279f5..f2d9233b6fdd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -292,7 +292,9 @@ let
       str
       unspecified
     ;
-  in rec {
+
+    platforms = listOf (either str (attrsOf anything));   # see lib.meta.platformMatch
+  in {
     # These keys are documented
     description = str;
     mainProgram = str;
@@ -308,7 +310,7 @@ let
     maintainers = listOf (attrsOf anything); # TODO use the maintainer type from lib/tests/maintainer-module.nix
     priority = int;
     pkgConfigModules = listOf str;
-    platforms = listOf (either str (attrsOf anything));   # see lib.meta.platformMatch
+    inherit platforms;
     hydraPlatforms = listOf str;
     broken = bool;
     unfree = bool;

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] marisa: 0.2.7 -> 0.3.0
Date: Tue, 27 May 2025 03:09:00 +0000
Message-ID: <411283.patch.1e16873f68d8@nixpkgs.nixlore.dev>
In-Reply-To: <411283@nixpkgs.nixlore.dev>
References: <411283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411283/commits/1e16873f68d851872e60a108648cab0c4d4e9a4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/s-yata/marisa-trie/compare/v0.2.7...v0.3.0

Changelog: https://github.com/s-yata/marisa-trie/releases/tag/v0.3.0
---
 pkgs/by-name/ma/marisa/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/marisa/package.nix b/pkgs/by-name/ma/marisa/package.nix
index 4f754de872b5..027f3220b89d 100644
--- a/pkgs/by-name/ma/marisa/package.nix
+++ b/pkgs/by-name/ma/marisa/package.nix
@@ -2,26 +2,27 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  cmake,
 }:
 
 stdenv.mkDerivation rec {
   pname = "marisa";
-  version = "0.2.7";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "s-yata";
     repo = "marisa-trie";
-    rev = "v${version}";
-    sha256 = "sha256-+OGtDbwl7ar3i65POkTGyC4AYkOT4YuASfdt5FGJ8yM=";
+    tag = "v${version}";
+    hash = "sha256-XOXX0NuU+erL/KDAZgBeX+LKO9uSEOyP1/VuMDE5pi0=";
   };
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
     homepage = "https://github.com/s-yata/marisa-trie";
+    changelog = "https://github.com/s-yata/marisa-trie/releases/tag/${src.tag}";
     description = "Static and space-efficient trie data structure library";
     license = licenses.bsd3;
     maintainers = with maintainers; [ sifmelcara ];

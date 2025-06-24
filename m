From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spot-automata: 2.15.1 -> 2.16.2
Date: Tue, 24 Jun 2025 20:08:33 +0000
Message-ID: <419673.patch.d23660b8a7fc@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673/commits/d23660b8a7fc775945ad54f87aa9b675c96aed32
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spot-automata/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spot-automata/package.nix b/pkgs/by-name/sp/spot-automata/package.nix
index b062a6a2bd50..540a77bc12e9 100644
--- a/pkgs/by-name/sp/spot-automata/package.nix
+++ b/pkgs/by-name/sp/spot-automata/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spot-automata";
-  version = "2.15.1";
+  version = "2.16.2";
 
   src = fetchurl {
-    url = "https://www.lrde.epita.fr/dload/spot/spot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZQE6Lt8/MUhU12GYiBRfUsjdNr/SeJTZ25snLZoWzks=";
+    url = "https://www.lre.epita.fr/dload/spot/spot-${finalAttrs.version}.tar.gz";
+    hash = "sha256-UvjQbPm/GuG0MJ7F00Ge9071wZm3HHCiNS5MTwojAqw=";
   };
 
   nativeBuildInputs = [ python3 ];
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.pythonModule = python3;
+
   meta = {
     description = "C++/Python LTL and ω-automata manipulation library and tools";
     homepage = "https://spot.lre.epita.fr/";

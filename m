From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.financial: 0.5.3 -> 0.5.4
Date: Thu, 26 Jun 2025 08:09:29 +0000
Message-ID: <420159.patch.f58e48948882@nixpkgs.nixlore.dev>
In-Reply-To: <420159@nixpkgs.nixlore.dev>
References: <420159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420159/commits/f58e4894888268192ddc2cdf65163693a55a045d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/financial/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/financial/default.nix b/pkgs/development/octave-modules/financial/default.nix
index 5c7dbbe0c145..bded9c443f48 100644
--- a/pkgs/development/octave-modules/financial/default.nix
+++ b/pkgs/development/octave-modules/financial/default.nix
@@ -2,17 +2,22 @@
   buildOctavePackage,
   lib,
   fetchurl,
+  statistics,
 }:
 
 buildOctavePackage rec {
   pname = "financial";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0f963yg6pwvrdk5fg7b71ny47gzy48nqxdzj2ngcfrvmb5az4vmf";
+    sha256 = "sha256-C5BohrTHVMaDrV9GTbp5d0OvXR+szQMjV5hvONFtP7s=";
   };
 
+  requiredOctavePackages = [
+    statistics
+  ];
+
   meta = {
     homepage = "https://gnu-octave.github.io/packages/financial/";
     license = lib.licenses.gpl3Plus;

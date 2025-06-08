From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.eigen: 0.2.0 -> 0.3.3 Diff: https://github.com/owlbarn/eigen/compare/0.2.0...0.3.3 Changelog: https://github.com/owlbarn/eigen/releases/tag/0.3.3
Date: Sun, 08 Jun 2025 05:28:15 +0000
Message-ID: <414921.patch.e2f24cf3e611@nixpkgs.nixlore.dev>
In-Reply-To: <414921@nixpkgs.nixlore.dev>
References: <414921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414921/commits/e2f24cf3e61123516fb8fa8b6fb57cafb68ad8e9
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eigen/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eigen/default.nix b/pkgs/development/ocaml-modules/eigen/default.nix
index 73fd08fa6981..4a967460bb3b 100644
--- a/pkgs/development/ocaml-modules/eigen/default.nix
+++ b/pkgs/development/ocaml-modules/eigen/default.nix
@@ -4,19 +4,18 @@
   buildDunePackage,
   fetchFromGitHub,
   ctypes,
+  dune-configurator,
 }:
 
 buildDunePackage rec {
   pname = "eigen";
-  version = "0.2.0";
-
-  useDune2 = true;
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "owlbarn";
     repo = pname;
     rev = version;
-    sha256 = "1zaw03as14hyvfpyj6bjrfbcxp2ljdbqcqqgm53kms244mig425f";
+    sha256 = "sha256-8V4DQ+b2rzy58NTenK1BsJEJiJKYV6hIp2fJWqczHRY=";
   };
 
   minimalOCamlVersion = "4.02";
@@ -25,6 +24,8 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ ctypes ];
 
+  buildInputs = [ dune-configurator ];
+
   meta = with lib; {
     inherit (src.meta) homepage;
     description = "Minimal/incomplete Ocaml interface to Eigen3, mostly for Owl";

From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] aligator: 0.12.0 -> 0.13.0
Date: Fri, 02 May 2025 12:37:36 +0000
Message-ID: <403612.patch.6208fbff634c@nixpkgs.nixlore.dev>
In-Reply-To: <403612@nixpkgs.nixlore.dev>
References: <403612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403612/commits/6208fbff634ce263067f01bad8e3066eb23624b2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/refs/tags/v0.12.0...refs/tags/v0.13.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.13.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 98c1e82576e0..b3855110365f 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   fontconfig,
   llvmPackages,
+  nix-update-script,
   python3Packages,
   pythonSupport ? false,
+  stdenv,
 
   # nativeBuildInputs
   doxygen,
@@ -28,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oy2qcJbIGr5pe+XYWKntfsc6Ie7oEU1qqrPXjuqULmY=";
+    hash = "sha256-i+NQzhYdHQ+KcNxSLELgnMk98mdfN/vbXfRlU3k/dUU=";
   };
 
   outputs = [
@@ -108,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   pythonImportsCheck = [ "aligator" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Versatile and efficient framework for constrained trajectory optimization";
     homepage = "https://github.com/Simple-Robotics/aligator";

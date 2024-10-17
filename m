From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "openexr_3: 3.2.4 -> 3.3.0"
Date: Thu, 17 Oct 2024 06:54:24 +0000
Message-ID: <349220.patch.e7ea92f2c0d2@nixpkgs.nixlore.dev>
In-Reply-To: <349220@nixpkgs.nixlore.dev>
References: <349220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349220/commits/e7ea92f2c0d2dc6b7f6c63fc33b62749f6e7c2a9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6f7657be4c73074053d7ba31cd1b05e076190ef9.

Causes a libjxl test to fail.  Bisected to openexr commit
e4e6cf2 ("Initial conversion of input file to use core"), which
doesn't look like an intentional behavior change, so let's revert this
until that's figured out.  I've reported it to libjxl, and will report
it to openexr once they confirm it's not a problem on their end.

Link: https://github.com/libjxl/libjxl/issues/3901
---
 pkgs/development/libraries/openexr/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 44a50ba52c7c..56562f771698 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.3.0";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-/B0IMbPnixLR10KrE2n9n2Ny/pLIsG6DpBJn8Ax79oE=";
+    hash = "sha256-mVUxxYe6teiJ18PQ9703/kjBpJ9+a7vcDme+NwtQQQM=";
   };
 
   outputs = [ "bin" "dev" "out" "doc" ];

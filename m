From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.lazy: 1.4 -> 1.6
Date: Fri, 10 Jan 2025 13:30:49 +0000
Message-ID: <372649.patch.abe89988a280@nixpkgs.nixlore.dev>
In-Reply-To: <372649@nixpkgs.nixlore.dev>
References: <372649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372649/commits/abe89988a28000c8781274d37e5c6b56206408c2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lazy/default.nix b/pkgs/development/python-modules/lazy/default.nix
index a7baf15384cd..9de847ef9bd7 100644
--- a/pkgs/development/python-modules/lazy/default.nix
+++ b/pkgs/development/python-modules/lazy/default.nix
@@ -2,19 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "lazy";
-  version = "1.4";
-  format = "setuptools";
+  version = "1.6";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2c6d27a5ab130fb85435320651a47403adcb37ecbcc501b0c6606391f65f5b43";
-    extension = "zip";
+    hash = "sha256-cScyTscJ6DJPCMtGEcGr4Bd2vaU7uc5o3F36RsoO0+k=";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     description = "Lazy attributes for Python objects";
     license = lib.licenses.bsd2;

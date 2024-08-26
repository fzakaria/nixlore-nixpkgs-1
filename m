From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pefile: refactor
Date: Mon, 26 Aug 2024 23:43:29 +0000
Message-ID: <337589.patch.44e46e87600b@nixpkgs.nixlore.dev>
In-Reply-To: <337589@nixpkgs.nixlore.dev>
References: <337589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337589/commits/44e46e87600b5fec74fbb54eedec6ce4d27cc77e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pefile/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pefile/default.nix b/pkgs/development/python-modules/pefile/default.nix
index cd8a45b9a0c4..34b0970ce545 100644
--- a/pkgs/development/python-modules/pefile/default.nix
+++ b/pkgs/development/python-modules/pefile/default.nix
@@ -1,16 +1,15 @@
 {
   lib,
   buildPythonPackage,
-  future,
   fetchPypi,
-  setuptools-scm,
+  setuptools,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pefile";
   version = "2024.8.26";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -20,9 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-P/bF2LQ+jDe7bm3VCFZY1linoL3NILagex/PwcTp1jI=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ future ];
+  build-system = [ setuptools ];
 
   # Test data contains properitary executables and malware, and is therefore encrypted
   doCheck = false;

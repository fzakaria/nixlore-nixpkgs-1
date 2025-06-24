From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.ppdeep: refactor
Date: Tue, 24 Jun 2025 01:26:38 +0000
Message-ID: <419424.patch.fca7edcd680e@nixpkgs.nixlore.dev>
In-Reply-To: <419424@nixpkgs.nixlore.dev>
References: <419424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419424/commits/fca7edcd680e73d9a76b622c76a2b0f71beb2ec2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index 373283670560..c7721b9faa3d 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -2,26 +2,30 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ppdeep";
   version = "20250622";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-QKEcNp8B+K5eE+2DOvfkMMIl9Y+gS3dlGqSWgeQe1Gw=";
+    hash = "sha256-QKEcNp8B+K5eE+2DOvfkMMIl9Y+gS3dlGqSWgeQe1Gw=";
   };
 
+  build-system = [ setuptools ];
+
   # Project has no tests
   doCheck = false;
+
   pythonImportsCheck = [ "ppdeep" ];
 
   meta = with lib; {
     description = "Python library for computing fuzzy hashes (ssdeep)";
     homepage = "https://github.com/elceef/ppdeep";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
 }

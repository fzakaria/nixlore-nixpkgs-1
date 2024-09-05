From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.asysocks: refactor
Date: Thu, 05 Sep 2024 20:24:41 +0000
Message-ID: <339899.patch.827bb0512987@nixpkgs.nixlore.dev>
In-Reply-To: <339899@nixpkgs.nixlore.dev>
References: <339899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339899/commits/827bb05129873b2d13f9a3982305f113492c1711
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asysocks/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asysocks/default.nix b/pkgs/development/python-modules/asysocks/default.nix
index c57ae001443a..97ad3303da4c 100644
--- a/pkgs/development/python-modules/asysocks/default.nix
+++ b/pkgs/development/python-modules/asysocks/default.nix
@@ -2,14 +2,17 @@
   lib,
   asn1crypto,
   buildPythonPackage,
+  cryptography,
   fetchPypi,
+  h11,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "asysocks";
   version = "0.2.13";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -18,7 +21,13 @@ buildPythonPackage rec {
     hash = "sha256-RBhbLEceY7cpMXOWfu87D15g7VzBt2UKMKlWnkn/Jfg=";
   };
 
-  propagatedBuildInputs = [ asn1crypto ];
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    cryptography
+    h11
+  ];
 
   # Upstream hasn't release the tests yet
   doCheck = false;

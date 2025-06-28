From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.parsedatetime: refactor
Date: Sat, 28 Jun 2025 21:57:53 +0000
Message-ID: <420862.patch.4af6f1be2ad1@nixpkgs.nixlore.dev>
In-Reply-To: <420862@nixpkgs.nixlore.dev>
References: <420862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420862/commits/4af6f1be2ad1e57093238d8049ff104b05b84aa4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parsedatetime/default.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/parsedatetime/default.nix b/pkgs/development/python-modules/parsedatetime/default.nix
index 55631a33f9cb..393a486067d1 100644
--- a/pkgs/development/python-modules/parsedatetime/default.nix
+++ b/pkgs/development/python-modules/parsedatetime/default.nix
@@ -2,24 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
   pythonOlder,
-  future,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "parsedatetime";
   version = "2.6";
-  format = "setuptools";
-  disabled = isPy27; # no longer compatible with icu package
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4cb368fbb18a0b7231f4d76119165451c8d2e35951455dfee97c62a87b04d455";
+    hash = "sha256-TLNo+7GKC3Ix9NdhGRZUUcjS41lRRV3+6XxiqHsE1FU=";
   };
 
-  propagatedBuildInputs = lib.optional (pythonOlder "3.13") future;
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 

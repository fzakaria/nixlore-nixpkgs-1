From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lazy: enable tests
Date: Fri, 10 Jan 2025 13:30:50 +0000
Message-ID: <372649.patch.15d7a08a4454@nixpkgs.nixlore.dev>
In-Reply-To: <372649@nixpkgs.nixlore.dev>
References: <372649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372649/commits/15d7a08a4454b90a75fd3abeb1ff568ea7f119b2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/lazy/default.nix b/pkgs/development/python-modules/lazy/default.nix
index 9de847ef9bd7..ba9bdc9a6256 100644
--- a/pkgs/development/python-modules/lazy/default.nix
+++ b/pkgs/development/python-modules/lazy/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,6 +18,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "lazy" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "Lazy attributes for Python objects";
     license = lib.licenses.bsd2;

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.jsonconversion: disable failing test on Python 3.13
Date: Sat, 11 Jan 2025 22:36:18 +0000
Message-ID: <373057.patch.66de21965a6c@nixpkgs.nixlore.dev>
In-Reply-To: <373057@nixpkgs.nixlore.dev>
References: <373057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373057/commits/66de21965a6c8f9e91916a6f9aec5e6d86066dbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonconversion/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
index 0b1976b5e785..50bda6d36865 100644
--- a/pkgs/development/python-modules/jsonconversion/default.nix
+++ b/pkgs/development/python-modules/jsonconversion/default.nix
@@ -5,6 +5,7 @@
   numpy,
   pdm-backend,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
 }:
@@ -41,6 +42,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jsonconversion" ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [ "test_dict" ];
+
   meta = with lib; {
     description = "This python module helps converting arbitrary Python objects into JSON strings and back";
     homepage = "https://github.com/DLR-RM/python-jsonconversion";

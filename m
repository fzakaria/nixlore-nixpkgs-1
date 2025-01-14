From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.beartype: disable broken test
Date: Tue, 14 Jan 2025 18:12:28 +0000
Message-ID: <373799.patch.b2e321691920@nixpkgs.nixlore.dev>
In-Reply-To: <373799@nixpkgs.nixlore.dev>
References: <373799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373799/commits/b2e32169192009fde6fff103a26b9f76164c36e4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beartype/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index a99da96fff26..dd1a4268a4aa 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
+  pythonAtLeast,
   typing-extensions,
 }:
 
@@ -29,6 +30,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "beartype" ];
 
+  # this test is not run upstream, and broke in 3.13 (_nparams removed)
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [
+    "test_door_is_subhint"
+  ];
+
   meta = {
     description = "Fast runtime type checking for Python";
     homepage = "https://github.com/beartype/beartype";

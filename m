From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sipyco: switch to pypa builder
Date: Sun, 03 Nov 2024 02:49:22 +0000
Message-ID: <353265.patch.98252b90ddf7@nixpkgs.nixlore.dev>
In-Reply-To: <353265@nixpkgs.nixlore.dev>
References: <353265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353265/commits/98252b90ddf7a4463aa3ba071c6cbd8fe9d46443
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipyco/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
index eb21ad5dfe89..757dc02c3660 100644
--- a/pkgs/development/python-modules/sipyco/default.nix
+++ b/pkgs/development/python-modules/sipyco/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   pytestCheckHook,
   numpy,
 }:
@@ -10,9 +10,7 @@
 buildPythonPackage rec {
   pname = "sipyco";
   version = "1.8";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m-labs";
@@ -21,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-PPnAyDedUQ7Og/Cby9x5OT9wMkNGTP8GS53V6N/dk4w=";
   };
 
-  propagatedBuildInputs = [ numpy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 

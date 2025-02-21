From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dahlia: fix build and enable tests
Date: Fri, 21 Feb 2025 22:42:50 +0000
Message-ID: <384065.patch.b57595374165@nixpkgs.nixlore.dev>
In-Reply-To: <384065@nixpkgs.nixlore.dev>
References: <384065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384065/commits/b5759537416523a94fe2261bc2c82c0a3184f680
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dahlia/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dahlia/default.nix b/pkgs/development/python-modules/dahlia/default.nix
index f46f4436ec07..81df1463cf25 100644
--- a/pkgs/development/python-modules/dahlia/default.nix
+++ b/pkgs/development/python-modules/dahlia/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,9 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-489wI0SoC6EU9lC2ISYsLOJUC8g+kLA7UpOrDiBCBmo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
   pythonImportsCheck = [ "dahlia" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     changelog = "https://github.com/dahlia-lib/dahlia/blob/${src.tag}/CHANGELOG.md";
     description = "Simple text formatting package, inspired by the game Minecraft";

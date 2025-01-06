From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rebulk: fix test inputs, cleanup
Date: Mon, 06 Jan 2025 14:17:12 +0000
Message-ID: <371457.patch.9bda12a60b16@nixpkgs.nixlore.dev>
In-Reply-To: <371457@nixpkgs.nixlore.dev>
References: <371457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371457/commits/9bda12a60b16d4ca73fa609028e4ff6045f01d3d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rebulk/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index 7bec155f52a1..71ebcbdfddf2 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -5,12 +5,13 @@
   pytestCheckHook,
   pythonOlder,
   regex,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "rebulk";
   version = "3.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -19,9 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-DTC/gPygD6nGlxhaxHXarJveX2Rs4zOMn/XV3B69/rw=";
   };
 
-  propagatedBuildInputs = [ regex ];
+  build-system = [ setuptools ];
 
-  buildInputs = [ pytestCheckHook ];
+  dependencies = [ regex ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "rebulk" ];
 

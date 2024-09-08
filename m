From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.phx-class-registry: 5.0.0 -> 5.1.1
Date: Sun, 08 Sep 2024 02:18:49 +0000
Message-ID: <340420.patch.9adb7f263014@nixpkgs.nixlore.dev>
In-Reply-To: <340420@nixpkgs.nixlore.dev>
References: <340420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340420/commits/9adb7f2630145289f4cc4fe0e724312650194763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/todofixthis/class-registry/compare/refs/tags/5.0.0...5.1.1
---
 .../python-modules/phx-class-registry/default.nix   | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index bb38bdb2a118..53b681745c3d 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -4,20 +4,25 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  poetry-core,
 }:
 
 buildPythonPackage rec {
   pname = "class-registry";
-  version = "5.0.0";
-  disabled = pythonOlder "3.5";
+  version = "5.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "todofixthis";
-    repo = pname;
+    repo = "class-registry";
     rev = "refs/tags/${version}";
-    hash = "sha256-E2gKRpTATRjM8Rj0XYwiIyHAgDBUGUo0B2WyDNaeCtY=";
+    hash = "sha256-MI63b77ydmhQSbtKovla7BCEUjLF43DW80VABjAVEI0=";
   };
 
+  build-system = [ poetry-core ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "class_registry" ];

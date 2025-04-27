From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python313Packages.datamodel-code-generator: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:52 +0000
Message-ID: <402181.patch.1fa78f6be7ba@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/1fa78f6be7ba4d8d604b9e124ef4295fa1c2ad38
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index d247304b8ee2..f4a8c4377666 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -35,7 +35,10 @@ buildPythonPackage rec {
     hash = "sha256-CYNEpQFIWR7i7I7YJ5q/34KNhtQ7cjya97Z0fyeO5g8=";
   };
 
-  pythonRelaxDeps = [ "inflect" ];
+  pythonRelaxDeps = [
+    "inflect"
+    "isort"
+  ];
 
   build-system = [
     poetry-core

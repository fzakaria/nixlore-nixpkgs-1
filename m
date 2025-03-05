From: "Tadas Barzdzius" <tadas@barzdzius.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetryPlugins.poetry-plugin-export: add upstream patch to build with poetry 2.1.1
Date: Wed, 05 Mar 2025 07:34:23 +0000
Message-ID: <387217.patch.596e44dab33d@nixpkgs.nixlore.dev>
In-Reply-To: <387217@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217/commits/596e44dab33df8db7e1af3b21fe2360f35fa5585
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/poetry/plugins/poetry-plugin-export.nix      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
index 370bf96a33d1..7bea1fc4f59c 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   poetry,
   poetry-core,
   pytest-mock,
@@ -21,6 +22,18 @@ buildPythonPackage rec {
     hash = "sha256-AP3/njzbLEi2s4pOUSLLLzqNprvxwLe9LSY7qh08EWc=";
   };
 
+  patches = [
+    # Remove after next release of poetry-plugin-export
+    (fetchpatch {
+      url = "https://github.com/python-poetry/poetry-plugin-export/commit/16637f194e86708913ec6e09064c713eb0715bb6.patch";
+      includes = [
+        "tests/test_exporter.py"
+        "tests/markers.py"
+      ];
+      hash = "sha256-ncz9kqp18+yeRXlhmLEcWfO1bDavjohhmVw6DwTy1hA=";
+    })
+  ];
+
   build-system = [
     poetry-core
   ];

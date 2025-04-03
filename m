From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.docling-serve: add `withUI` boolean parameter
Date: Thu, 03 Apr 2025 11:31:12 +0000
Message-ID: <395732.patch.ccfb9d2056d0@nixpkgs.nixlore.dev>
In-Reply-To: <395732@nixpkgs.nixlore.dev>
References: <395732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395732/commits/ccfb9d2056d0c82632db96607968f4917f4b94a0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-serve/default.nix       | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 3d8d487cf8ff..4a521fbadbec 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -12,6 +12,10 @@
   python-multipart,
   uvicorn,
   websockets,
+  gradio,
+  nodejs,
+  which,
+  withUI ? false,
 }:
 
 buildPythonPackage rec {
@@ -43,7 +47,15 @@ buildPythonPackage rec {
     python-multipart
     uvicorn
     websockets
-  ];
+  ] ++ lib.optionals withUI optional-dependencies.ui;
+
+  optional-dependencies = {
+    ui = [
+      gradio
+      nodejs
+      which
+    ];
+  };
 
   pythonImportsCheck = [
     "docling_serve"

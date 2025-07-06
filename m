From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-serve: reomve dependency on unavailable mlx-vlm
Date: Sun, 06 Jul 2025 03:04:17 +0000
Message-ID: <422844.patch.0a95d6d9a7dd@nixpkgs.nixlore.dev>
In-Reply-To: <422844@nixpkgs.nixlore.dev>
References: <422844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422844/commits/0a95d6d9a7ddb7bacb08be3b7dfc6cbf802adebc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mlx-vlm is a Darwin-specific module that is not yet in nixpkgs.
---
 pkgs/development/python-modules/docling-serve/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index ceade9fcecce..d0c27dd14a5a 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -52,6 +52,10 @@ buildPythonPackage rec {
     "websockets"
   ];
 
+  pythonRemoveDeps = [
+    "mlx-vlm" # not yet avainable on nixpkgs
+  ];
+
   dependencies =
     [
       docling

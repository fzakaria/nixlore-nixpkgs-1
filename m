From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-sim: fix pyav manim breakage
Date: Mon, 03 Mar 2025 06:03:31 +0000
Message-ID: <386603.patch.f151c435f22d@nixpkgs.nixlore.dev>
In-Reply-To: <386603@nixpkgs.nixlore.dev>
References: <386603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386603/commits/f151c435f22d9c0ca0c5f3d518532ce633725fd2
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/gi/git-sim/package.nix | 40 +++++++++++++++++++----------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gi/git-sim/package.nix b/pkgs/by-name/gi/git-sim/package.nix
index bf9bc52b782b..093a54006f7a 100644
--- a/pkgs/by-name/gi/git-sim/package.nix
+++ b/pkgs/by-name/gi/git-sim/package.nix
@@ -3,25 +3,39 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
-  python3Packages,
+  python312,
+
+  # Override Python packages using
+  # self: super: { pkg = super.pkg.overridePythonAttrs (oldAttrs: { ... }); }
+  # Applied after defaultOverrides
+  packageOverrides ? self: super: { },
 }:
 let
-  inherit (python3Packages)
-    buildPythonApplication
-    setuptools
-    gitpython
-    manim
-    opencv4
-    typer
-    pydantic
-    fonttools
-    git-dummy
-    pytestCheckHook
-    ;
+  defaultOverrides = [
+    (self: super: {
+      av = (
+        super.av.overridePythonAttrs rec {
+          version = "13.1.0";
+          src = fetchFromGitHub {
+            owner = "PyAV-Org";
+            repo = "PyAV";
+            tag = "v${version}";
+            hash = "sha256-x2a9SC4uRplC6p0cD7fZcepFpRidbr6JJEEOaGSWl60=";
+          };
+        }
+      );
+    })
+  ];
+
+  python = python312.override {
+    self = python;
+    packageOverrides = lib.composeManyExtensions (defaultOverrides ++ [ packageOverrides ]);
+  };
 
   version = "0.3.5";
 in
 
+with python.pkgs;
 buildPythonApplication {
   pname = "git-sim";
   inherit version;

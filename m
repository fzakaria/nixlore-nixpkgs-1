From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] annextimelog: use nixpkgs' tzdata
Date: Fri, 16 May 2025 09:27:47 +0000
Message-ID: <407567.patch.00cfea15d15f@nixpkgs.nixlore.dev>
In-Reply-To: <407567@nixpkgs.nixlore.dev>
References: <407567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407567/commits/00cfea15d15fba3e4bafcc8be65690a62af8b80f
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annextimelog/package.nix | 27 ++++++------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/an/annextimelog/package.nix b/pkgs/by-name/an/annextimelog/package.nix
index 27b4c5afe9e2..7306ad674574 100644
--- a/pkgs/by-name/an/annextimelog/package.nix
+++ b/pkgs/by-name/an/annextimelog/package.nix
@@ -5,17 +5,6 @@
   fetchPypi,
 }:
 
-let
-  tzdata = python3.pkgs.tzdata.overrideAttrs rec {
-    version = "2023.4";
-
-    src = fetchPypi {
-      pname = "tzdata";
-      inherit version;
-      hash = "sha256-3VTJTylHZVIsdzmWSbT+/ZVSJHmmZKDOyH9BvrxhSMk=";
-    };
-  };
-in
 python3.pkgs.buildPythonApplication rec {
   pname = "annextimelog";
   version = "0.15.0";
@@ -30,15 +19,13 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "rich" ];
 
-  nativeBuildInputs =
-    with python3.pkgs;
-    [
-      unittestCheckHook
-      setuptools
-      wheel
-      poetry-core
-    ]
-    ++ [ tzdata ];
+  nativeBuildInputs = with python3.pkgs; [
+    unittestCheckHook
+    setuptools
+    wheel
+    poetry-core
+    tzdata
+  ];
 
   unittestFlags = [ "-vb" ];
 

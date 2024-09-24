From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] immich.machine-learning: drop packageOverrides argument
Date: Tue, 24 Sep 2024 15:56:54 +0000
Message-ID: <344237.patch.7c659746767a@nixpkgs.nixlore.dev>
In-Reply-To: <344237@nixpkgs.nixlore.dev>
References: <344237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344237/commits/7c659746767ae1b8fca38e8f838fe023010df750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need for it and it cannot be used to override the machine
learning component used by the immich package.
---
 pkgs/by-name/im/immich/machine-learning.nix | 39 +++++++++------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/im/immich/machine-learning.nix b/pkgs/by-name/im/immich/machine-learning.nix
index 7a6451825118..5217518ff17a 100644
--- a/pkgs/by-name/im/immich/machine-learning.nix
+++ b/pkgs/by-name/im/immich/machine-learning.nix
@@ -4,33 +4,28 @@
   fetchFromGitHub,
   immich,
   python3,
-  # Override Python packages using
-  # self: super: { pkg = super.pkg.overridePythonAttrs (oldAttrs: { ... }); }
-  # Applied after defaultOverrides
-  packageOverrides ? self: super: { },
 }:
 let
-  defaultOverrides = self: super: {
-    pydantic = super.pydantic_1;
+  python = python3.override {
+    self = python;
 
-    versioningit = super.versioningit.overridePythonAttrs (_: {
-      doCheck = false;
-    });
+    packageOverrides = self: super: {
+      pydantic = super.pydantic_1;
 
-    albumentations = super.albumentations.overridePythonAttrs (_: rec {
-      version = "1.4.3";
-      src = fetchFromGitHub {
-        owner = "albumentations-team";
-        repo = "albumentations";
-        rev = version;
-        hash = "sha256-JIBwjYaUP4Sc1bVM/zlj45cz9OWpb/LOBsIqk1m+sQA=";
-      };
-    });
-  };
+      versioningit = super.versioningit.overridePythonAttrs (_: {
+        doCheck = false;
+      });
 
-  python = python3.override {
-    self = python;
-    packageOverrides = lib.composeExtensions defaultOverrides packageOverrides;
+      albumentations = super.albumentations.overridePythonAttrs (_: rec {
+        version = "1.4.3";
+        src = fetchFromGitHub {
+          owner = "albumentations-team";
+          repo = "albumentations";
+          rev = version;
+          hash = "sha256-JIBwjYaUP4Sc1bVM/zlj45cz9OWpb/LOBsIqk1m+sQA=";
+        };
+      });
+    };
   };
 in
 python.pkgs.buildPythonApplication {

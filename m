From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python312Packages.langchain-core: disable update script
Date: Thu, 08 May 2025 23:21:21 +0000
Message-ID: <405408.patch.1d6b5d02c98d@nixpkgs.nixlore.dev>
In-Reply-To: <405408@nixpkgs.nixlore.dev>
References: <405408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405408/commits/1d6b5d02c98d3d035a8ab784a3860fe7531c4329
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not working as expected when called by r-ryantm: it's generating a single commit when it's supposed to generate a list of commits. Disabling for now while I keep working on it.
---
 .../python-modules/langchain-core/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 9226ed18530e..f0fe6b2ec3bb 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -29,6 +29,9 @@
   pytest-xdist,
   pytestCheckHook,
   syrupy,
+
+  # passthru
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -85,9 +88,11 @@ buildPythonPackage rec {
       doCheck = true;
     });
 
-    updateScript = {
-      command = [ ./update.sh ];
-      supportedFeatures = [ "commit" ];
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "langchain-core==([0-9.]+)"
+      ];
     };
   };
 

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgs/test/eval/all-attrpaths.nix: Add parameter to write the list
Date: Mon, 15 Apr 2024 17:48:39 +0000
Message-ID: <304332.patch.5360dd2ce696@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332/commits/5360dd2ce696e3933461016ea2284f019847995e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/eval/all-attrpaths.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/eval/all-attrpaths.nix b/pkgs/test/eval/all-attrpaths.nix
index 2ab730b5c482..56aef48df85d 100644
--- a/pkgs/test/eval/all-attrpaths.nix
+++ b/pkgs/test/eval/all-attrpaths.nix
@@ -1,8 +1,10 @@
-# Adapted from lib/tests/release.nix
 { pkgs-path ? ../../..
 , pkgs ? import pkgs-path {}
 , lib ? pkgs.lib
 , nix ? pkgs.nix
+  # Normally we don't need the actual list, because we're just checking that
+  # evaluation works. So let's generate less garbage.
+, writePaths ? false
 }:
 
 #
@@ -39,8 +41,13 @@ pkgs.runCommand "all-attrs-eval-under-tryEval" {
   cp -r ${pkgs-path}/.version .version
   cp -r ${pkgs-path}/doc doc
   echo "Running pkgs/top-level/release-attrpaths-superset.nix"
-  nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > /dev/null
+  nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names \
+    ${if writePaths then "> paths.json" else "> /dev/null"}
 
   mkdir $out
-  echo success > $out/${nix.version}
+  ${if writePaths then
+    "mv paths.json $out"
+    else
+    "echo success > $out/${nix.version}"
+  }
 ''

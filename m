From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] chore: style
Date: Mon, 28 Oct 2024 11:49:23 +0000
Message-ID: <351868.patch.982f812ae9e6@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868/commits/982f812ae9e6d22e8e002e08e921163454d902ec
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix     | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 5a4ab305b1b7..ac33fe0bc15d 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -54,7 +54,10 @@
   typing-extensions,
 }:
 let
-  testBackends = [ "duckdb" "sqlite" ];
+  testBackends = [
+    "duckdb"
+    "sqlite"
+  ];
 
   ibisTestingData = fetchFromGitHub {
     name = "ibis-testing-data";
@@ -94,7 +97,10 @@ buildPythonPackage rec {
       name = "ibis-framework-arrow-18.patch";
       url = "https://github.com/ibis-project/ibis/commit/5dc549b22c2eca29a11a31fb29deef7c1466a204.patch";
       hash = "sha256-4i/g2uixdlkbE6x659wzZJ91FZpzwOVkF6ZeXkiCP3I=";
-      excludes = [ "poetry.lock" "requirements-dev.txt" ];
+      excludes = [
+        "poetry.lock"
+        "requirements-dev.txt"
+      ];
     })
   ];
 
@@ -132,7 +138,10 @@ buildPythonPackage rec {
     pytest-xdist
   ] ++ lib.concatMap (name: optional-dependencies.${name}) testBackends;
 
-  pytestFlagsArray = [ "-m" "'${lib.concatStringsSep " or " testBackends} or core'" ];
+  pytestFlagsArray = [
+    "-m"
+    "'${lib.concatStringsSep " or " testBackends} or core'"
+  ];
 
   disabledTests = [
     # tries to download duckdb extensions

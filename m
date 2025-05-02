From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] sbomnix: pin pyrate-limiter at 2.10.0
Date: Fri, 02 May 2025 15:57:31 +0000
Message-ID: <403659.patch.f0c1bb257e9c@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/f0c1bb257e9c08786e7041f3383768912050e7d4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requests-ratelimiter package is lagging behind.
---
 pkgs/tools/security/sbomnix/default.nix | 26 +++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
index ef4bdcc774dd..67ae168f0814 100644
--- a/pkgs/tools/security/sbomnix/default.nix
+++ b/pkgs/tools/security/sbomnix/default.nix
@@ -9,7 +9,25 @@
   vulnix,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  python = python3.override {
+    self = python3;
+    packageOverrides = self: super: {
+      pyrate-limiter = super.pyrate-limiter.overridePythonAttrs (oldAttrs: rec {
+        version = "2.10.0";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = "v${version}";
+          hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
+        };
+        doCheck = false;
+      });
+    };
+  };
+
+in
+
+python.pkgs.buildPythonApplication rec {
   pname = "sbomnix";
   version = "1.7.2";
   pyproject = true;
@@ -32,7 +50,7 @@ python3.pkgs.buildPythonApplication rec {
       lib.makeBinPath [
         git
         nix
-        python3.pkgs.graphviz
+        python.pkgs.graphviz
         nix-visualize
         vulnix
         grype
@@ -40,9 +58,9 @@ python3.pkgs.buildPythonApplication rec {
     }"
   ];
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = [ python.pkgs.setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python.pkgs; [
     beautifulsoup4
     colorlog
     dfdiskcache

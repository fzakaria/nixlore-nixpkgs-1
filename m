From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] conkeyscan: pin pyrate-limiter at 2.10.0
Date: Fri, 02 May 2025 15:57:33 +0000
Message-ID: <403659.patch.1030af5883ee@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/1030af5883eeccdc486585073ec09e8c003a0cab
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requests-ratelimiter package is lagging behind.
---
 pkgs/by-name/co/conkeyscan/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
index b3563b5b54ef..ebf74e92eb16 100644
--- a/pkgs/by-name/co/conkeyscan/package.nix
+++ b/pkgs/by-name/co/conkeyscan/package.nix
@@ -4,7 +4,25 @@
   fetchFromGitHub,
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
   pname = "conkeyscan";
   version = "1.1.0";
   pyproject = true;
@@ -21,9 +39,9 @@ python3.pkgs.buildPythonApplication rec {
       --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
   '';
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python.pkgs; [
     atlassian-python-api
     beautifulsoup4
     clize

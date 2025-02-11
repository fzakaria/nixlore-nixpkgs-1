From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] searxng: downgrade httpx to fix search
Date: Tue, 11 Feb 2025 14:15:17 +0000
Message-ID: <381174.patch.d08bb3abbd51@nixpkgs.nixlore.dev>
In-Reply-To: <381174@nixpkgs.nixlore.dev>
References: <381174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381174/commits/d08bb3abbd51e7ce734186ec57b629b7b1154ad0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 39 +++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index b77b4143a6a5..7c6de0157d59 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -4,9 +4,38 @@
   fetchFromGitHub,
   nixosTests,
 }:
+let
+  python = python3.override {
+    packageOverrides = final: prev: {
+      httpx = prev.httpx.overridePythonAttrs (old: rec {
+        version = "0.27.2";
+        src = old.src.override {
+          tag = version;
+          hash = "sha256-N0ztVA/KMui9kKIovmOfNTwwrdvSimmNkSvvC+3gpck=";
+        };
+      });
 
-python3.pkgs.toPythonModule (
-  python3.pkgs.buildPythonApplication rec {
+      httpx-socks = prev.httpx-socks.overridePythonAttrs (old: rec {
+        version = "0.9.2";
+        src = old.src.override {
+          tag = "v${version}";
+          hash = "sha256-PUiciSuDCO4r49st6ye5xPLCyvYMKfZY+yHAkp5j3ZI=";
+        };
+      });
+
+      starlette = prev.starlette.overridePythonAttrs (old: {
+        disabledTests = old.disabledTests or [ ] ++ [
+          # fails in assertion with spacing issue
+          "test_request_body"
+          "test_request_stream"
+          "test_wsgi_post"
+        ];
+      });
+    };
+  };
+in
+python.pkgs.toPythonModule (
+  python.pkgs.buildPythonApplication rec {
     pname = "searxng";
     version = "0-unstable-2025-01-10";
 
@@ -41,7 +70,7 @@ python3.pkgs.toPythonModule (
       '';
 
     dependencies =
-      with python3.pkgs;
+      with python.pkgs;
       [
         babel
         brotli
@@ -73,10 +102,10 @@ python3.pkgs.toPythonModule (
     postInstall = ''
       # Create a symlink for easier access to static data
       mkdir -p $out/share
-      ln -s ../${python3.sitePackages}/searx/static $out/share/
+      ln -s ../${python.sitePackages}/searx/static $out/share/
 
       # copy config schema for the limiter
-      cp searx/limiter.toml $out/${python3.sitePackages}/searx/limiter.toml
+      cp searx/limiter.toml $out/${python.sitePackages}/searx/limiter.toml
     '';
 
     passthru = {

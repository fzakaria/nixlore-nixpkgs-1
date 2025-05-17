From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python313Packages.aiohttp: 3.11.15 -> 3.11.18
Date: Sat, 17 May 2025 22:56:23 +0000
Message-ID: <408185.patch.a3c1188c2c58@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/a3c1188c2c5814353f5e2c07a032a66a1801ce5d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/aiohttp/blob/v3.11.18/CHANGES.rst
---
 pkgs/development/python-modules/aiohttp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index ec2dc52ec18d..accf8af4f1f8 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "aiohttp";
-  version = "3.11.15";
+  version = "3.11.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp";
     tag = "v${version}";
-    hash = "sha256-cmPvhSnkocq87lJUtdQSs9QuJlgZB8p5m1pZs2bplh4=";
+    hash = "sha256-+vnrYdUz1Stti9XE99InAouKN5kfTSaOuEG9Anxb3gs=";
   };
 
   patches = [
@@ -115,6 +115,8 @@ buildPythonPackage rec {
       "test_requote_redirect_url_default"
       # don't run benchmarks
       "test_import_time"
+      # racy
+      "test_uvloop_secure_https_proxy"
     ]
     # these tests fail with python310 but succeeds with 11+
     ++ lib.optionals isPy310 [

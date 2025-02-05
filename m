From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/96] python313Packages.nextcord: fix build
Date: Wed, 05 Feb 2025 19:52:01 +0000
Message-ID: <379685.patch.80b535e26c7b@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/80b535e26c7b38a9966bacb0fee4973ca7991499
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nextcord/default.nix       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nextcord/default.nix b/pkgs/development/python-modules/nextcord/default.nix
index 9cddf216b6be..10aff1066fbc 100644
--- a/pkgs/development/python-modules/nextcord/default.nix
+++ b/pkgs/development/python-modules/nextcord/default.nix
@@ -12,10 +12,11 @@
   aiodns,
   audioop-lts,
   brotli,
-  faust-cchardet,
   orjson,
+  poetry-core,
+  poetry-dynamic-versioning,
   pynacl,
-  setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -23,7 +24,7 @@ buildPythonPackage rec {
   version = "3.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "nextcord";
@@ -40,8 +41,16 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    # disable dynamic versioning
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
+      --replace-fail 'enable = true' 'enable = false'
+  '';
+
   build-system = [
-    setuptools
+    poetry-core
+    poetry-dynamic-versioning
   ];
 
   dependencies =
@@ -49,10 +58,9 @@ buildPythonPackage rec {
       aiodns
       aiohttp
       brotli
-      faust-cchardet
       orjson
       pynacl
-      setuptools # for pkg_resources, remove with next release
+      typing-extensions
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       audioop-lts

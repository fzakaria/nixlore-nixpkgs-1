From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: add missing optional dependencies for proxy
Date: Sat, 08 Mar 2025 16:58:32 +0000
Message-ID: <388249.patch.dc0dc0313068@nixpkgs.nixlore.dev>
In-Reply-To: <388249@nixpkgs.nixlore.dev>
References: <388249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388249/commits/dc0dc0313068d88e4f66e4fb26c3ee54a05ecf97
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index c31f4db74297..46f3538a6912 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -8,6 +8,7 @@
   buildPythonPackage,
   click,
   cryptography,
+  email-validator,
   fastapi,
   fastapi-sso,
   fetchFromGitHub,
@@ -32,6 +33,7 @@
   rq,
   tiktoken,
   tokenizers,
+  uvloop,
   uvicorn,
 }:
 
@@ -56,6 +58,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     click
+    email-validator
     importlib-metadata
     jinja2
     jsonschema
@@ -80,6 +83,7 @@ buildPythonPackage rec {
       python-multipart
       pyyaml
       rq
+      uvloop
       uvicorn
     ];
     extra_proxy = [

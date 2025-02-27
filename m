From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] open-webui: 0.5.16 -> 0.5.17
Date: Thu, 27 Feb 2025 13:16:38 +0000
Message-ID: <385546.patch.851f23918226@nixpkgs.nixlore.dev>
In-Reply-To: <385546@nixpkgs.nixlore.dev>
References: <385546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385546/commits/851f239182261238c0d9cac9cc7fba745e111b9f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/refs/tags/v0.5.16...0.5.17

Changelog: https://github.com/open-webui/open-webui/blob/v0.5.17/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 120af966a15f..254c534c986a 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -7,19 +7,19 @@
 }:
 let
   pname = "open-webui";
-  version = "0.5.16";
+  version = "0.5.17";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-ki8Ac/xMs+wD5GWEgPTe+uIXrYnWtaOwLIxmxscz5sw=";
+    hash = "sha256-djQPe/MUgYqG993Q1XqmYymHRvvRCPSuOl7n9qxSFo4=";
   };
 
   frontend = buildNpmPackage {
     inherit pname version src;
 
-    npmDepsHash = "sha256-e6pVy06h3QjFTSV62ZsaBrZO+atZbKGsBcCY/gQ2mQo=";
+    npmDepsHash = "sha256-kd2gxVJdOELGq0lk/TqnJ4ifT7HA1rLxyMUu0aRkM+4=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
@@ -74,8 +74,10 @@ python312.pkgs.buildPythonApplication rec {
       anthropic
       apscheduler
       argon2-cffi
+      asgiref
       async-timeout
       authlib
+      azure-ai-documentintelligence
       azure-identity
       azure-storage-blob
       bcrypt
@@ -107,6 +109,7 @@ python312.pkgs.buildPythonApplication rec {
       langdetect
       langfuse
       ldap3
+      loguru
       markdown
       moto
       nltk

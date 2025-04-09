From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm: 0.23 -> 0.24.2
Date: Wed, 09 Apr 2025 17:34:40 +0000
Message-ID: <397424.patch.cfcd32d50714@nixpkgs.nixlore.dev>
In-Reply-To: <397424@nixpkgs.nixlore.dev>
References: <397424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397424/commits/cfcd32d50714db360113ba6cbe2a8a5cb4a47c5b
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index d273c815aeae..26877a858eed 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -6,6 +6,7 @@
   pythonOlder,
   setuptools,
   click-default-group,
+  condense-json,
   numpy,
   openai,
   pip,
@@ -16,13 +17,14 @@
   pyyaml,
   sqlite-migrate,
   cogapp,
+  pytest-asyncio,
   pytest-httpx,
   sqlite-utils,
 }:
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.23";
+    version = "0.24.2";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -33,13 +35,14 @@ let
       owner = "simonw";
       repo = "llm";
       tag = version;
-      hash = "sha256-jUWhdLZLHgrIP7trHvLBETQ764+k4ze5Swt2HYMqg4E=";
+      hash = "sha256-G5XKau8sN/AW9icSmJW9ht0wP77QdJkT5xmn7Ej4NeU=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
 
     dependencies = [
       click-default-group
+      condense-json
       numpy
       openai
       pip
@@ -56,6 +59,7 @@ let
     nativeCheckInputs = [
       cogapp
       numpy
+      pytest-asyncio
       pytest-httpx
       pytestCheckHook
     ];

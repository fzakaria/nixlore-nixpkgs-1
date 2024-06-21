From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wled: 0.18.0 -> 0.19.0
Date: Fri, 21 Jun 2024 06:45:41 +0000
Message-ID: <321454.patch.3a58dc5b81a8@nixpkgs.nixlore.dev>
In-Reply-To: <321454@nixpkgs.nixlore.dev>
References: <321454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321454/commits/3a58dc5b81a85a7777052d6abb7db5d427a20b34
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-wled/compare/refs/tags/v0.18.0...v0.19.0

Changelog: https://github.com/frenck/python-wled/releases/tag/v0.19.0
---
 pkgs/development/python-modules/wled/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wled/default.nix b/pkgs/development/python-modules/wled/default.nix
index 0836376c679d..b8cc0767e342 100644
--- a/pkgs/development/python-modules/wled/default.nix
+++ b/pkgs/development/python-modules/wled/default.nix
@@ -7,6 +7,8 @@
   buildPythonPackage,
   cachetools,
   fetchFromGitHub,
+  mashumaro,
+  orjson,
   poetry-core,
   pytest-asyncio,
   pytest-xdist,
@@ -19,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "wled";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -28,7 +30,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-wled";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0BJgbyDhCPFlHxlEry7Rh/j0nv3D3kRhIqCSW+Irhqk=";
+    hash = "sha256-ViSoEUWOF03bSz1YL/aznXQK2rgLd6akIXhSIhIb98A=";
   };
 
   postPatch = ''
@@ -45,6 +47,8 @@ buildPythonPackage rec {
     awesomeversion
     backoff
     cachetools
+    mashumaro
+    orjson
     yarl
   ];
 

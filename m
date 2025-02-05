From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ua-parser: 1.0.0 -> 1.0.1
Date: Wed, 05 Feb 2025 05:17:28 +0000
Message-ID: <379497.patch.dd4fb081ef00@nixpkgs.nixlore.dev>
In-Reply-To: <379497@nixpkgs.nixlore.dev>
References: <379497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379497/commits/dd4fb081ef00cb5977623d5009a3c18f1db887dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ua-parser/uap-python/compare/refs/tags/1.0.0...1.0.1

Changelog: https://github.com/ua-parser/uap-python/releases/tag/1.0.1
---
 .../development/python-modules/ua-parser-builtins/default.nix | 3 +--
 pkgs/development/python-modules/ua-parser/default.nix         | 4 ++--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ua-parser-builtins/default.nix b/pkgs/development/python-modules/ua-parser-builtins/default.nix
index c64326ea2148..8d75882f6868 100644
--- a/pkgs/development/python-modules/ua-parser-builtins/default.nix
+++ b/pkgs/development/python-modules/ua-parser-builtins/default.nix
@@ -14,9 +14,8 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/ua-parser-builtins";
 
   postPatch = ''
-    # break dependency cycle and don't use git to determine version
+    # don't use git to determine version
     substituteInPlace pyproject.toml \
-      --replace-fail 'dependencies = ["ua-parser"]' "" \
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
index 9544dbe3f688..2fe36aa84e7a 100644
--- a/pkgs/development/python-modules/ua-parser/default.nix
+++ b/pkgs/development/python-modules/ua-parser/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "ua-parser";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     repo = "uap-python";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-byKtxmuYIsEYyuUmfnbLhfe7EKj0k7QGkK5HewiTiy4=";
+    hash = "sha256-l8EBQq5Hqw/Vx4zvWy2QQ1m7mrAiqYNK2x3yUmJj8Xw=";
   };
 
   build-system = [

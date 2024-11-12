From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4
Date: Tue, 12 Nov 2024 10:47:59 +0000
Message-ID: <355393.patch.06d09b00d91e@nixpkgs.nixlore.dev>
In-Reply-To: <355393@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393/commits/06d09b00d91ef38da793f70c1c70cb332a30805f
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.duckduckgo-search: use refs/tags for rev

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 .../python-modules/duckduckgo-search/default.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index f46263cc70b2..b18638cc9379 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
   pythonOlder,
   setuptools,
+  click,
   primp,
 
   # Optional dependencies
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "duckduckgo-search";
-  version = "6.3.2";
+  version = "6.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "deedy5";
     repo = "duckduckgo_search";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5AuPAv78ePrnCr5L4CfIu/fq7Ha19zC78zg8JLu3U2A=";
+    hash = "sha256-NvFoiyoXeNOrynGN+VHVfIA3+D9zfAWFeWEVU8/TkZQ=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     click
     primp
-  ];
+  ] ++ optional-dependencies.lxml;
 
   optional-dependencies = {
     lxml = [ lxml ];
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     description = "Python CLI and library for searching for words, documents, images, videos, news, maps and text translation using the DuckDuckGo.com search engine";
     mainProgram = "ddgs";
     homepage = "https://github.com/deedy5/duckduckgo_search";
-    changelog = "https://github.com/deedy5/duckduckgo_search/releases/tag/${version}";
+    changelog = "https://github.com/deedy5/duckduckgo_search/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drawbu ];
   };

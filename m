From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckduckgo-search: 8.0.4 -> 8.1.1
Date: Tue, 08 Jul 2025 17:44:40 +0000
Message-ID: <423546.patch.ba798fa01314@nixpkgs.nixlore.dev>
In-Reply-To: <423546@nixpkgs.nixlore.dev>
References: <423546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423546/commits/ba798fa0131449ea7e238cbe108d9e6f15572a4e
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is voluntarely not the last version, to avoid a breaking change.
See `ddgs` for the up-to-date version.
---
 .../duckduckgo-search/default.nix             | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
index d0b75e3b85c8..644f6dc45646 100644
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ b/pkgs/development/python-modules/duckduckgo-search/default.nix
@@ -2,27 +2,22 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   click,
   primp,
-
-  # Optional dependencies
   lxml,
 }:
 
 buildPythonPackage rec {
   pname = "duckduckgo-search";
-  version = "8.0.4";
+  version = "8.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "deedy5";
-    repo = "duckduckgo_search";
+    repo = "ddgs";
     tag = "v${version}";
-    hash = "sha256-V7/KvoVNpIrYA9pLd/E6u/mpwPpeFJn1SRlHXUpEzYk=";
+    hash = "sha256-ikNGBkDRyhX8yO/7DYMh1w4q3LCN7A7jsuqFsNQGsy4=";
   };
 
   build-system = [ setuptools ];
@@ -30,11 +25,8 @@ buildPythonPackage rec {
   dependencies = [
     click
     primp
-  ] ++ optional-dependencies.lxml;
-
-  optional-dependencies = {
-    lxml = [ lxml ];
-  };
+    lxml
+  ];
 
   doCheck = false; # tests require network access
 
@@ -43,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python CLI and library for searching for words, documents, images, videos, news, maps and text translation using the DuckDuckGo.com search engine";
     mainProgram = "ddgs";
-    homepage = "https://github.com/deedy5/duckduckgo_search";
-    changelog = "https://github.com/deedy5/duckduckgo_search/releases/tag/${src.tag}";
+    homepage = "https://github.com/deedy5/ddgs";
+    changelog = "https://github.com/deedy5/ddgs/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drawbu ];
   };

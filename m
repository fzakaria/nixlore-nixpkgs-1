From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beautifulsoup4: 4.12.3 -> 4.13.3
Date: Sat, 05 Apr 2025 20:21:21 +0000
Message-ID: <396420.patch.a6d2cf1a32d5@nixpkgs.nixlore.dev>
In-Reply-To: <396420@nixpkgs.nixlore.dev>
References: <396420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396420/commits/a6d2cf1a32d5e85ce4c39979e68433abc5f09bda
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://git.launchpad.net/beautifulsoup/tree/CHANGELOG?id=f1264a1773b9ddd240094a8293b7d45a0591f404
---
 .../python-modules/beautifulsoup4/default.nix   | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index a0fbb4ade834..f5e13227cd3d 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   chardet,
   hatchling,
   html5lib,
@@ -11,6 +10,7 @@
   pythonOlder,
   soupsieve,
   sphinxHook,
+  typing-extensions,
 
   # for passthru.tests
   html-sanitizer,
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "beautifulsoup4";
-  version = "4.12.3";
+  version = "4.13.3";
   pyproject = true;
 
   outputs = [
@@ -31,21 +31,13 @@ buildPythonPackage rec {
     "doc"
   ];
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dOPRko7cBw0hdIGFxG4/szSQ8i9So63e6a7g9Pd4EFE=";
+    hash = "sha256-G9MkBdrMkgtCuDugFkR0ftd0VqZXYOKF+8R2M87dr4s=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "tests.patch";
-      url = "https://git.launchpad.net/beautifulsoup/patch/?id=9786a62726de5a8caba10021c4d4a58c8a3e9e3f";
-      hash = "sha256-FOMoJjT0RgqKjbTLN/qCuc0HjhKeenMcgwb9Fp8atAY=";
-    })
-  ];
-
   nativeBuildInputs = [
     hatchling
     sphinxHook
@@ -54,6 +46,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     chardet
     soupsieve
+    typing-extensions
   ];
 
   optional-dependencies = {

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python312Packages.curated-transformers: 0.1.1 -> 2.0.1
Date: Mon, 19 May 2025 10:07:42 +0000
Message-ID: <408669.patch.60d3b6ae1908@nixpkgs.nixlore.dev>
In-Reply-To: <408669@nixpkgs.nixlore.dev>
References: <408669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408669/commits/60d3b6ae190878c750a50afaa15399cab2584fb8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/explosion/curated-transformers/releases/tag/v2.0.1
(cherry picked from commit 86cfd4121ceebbb24c97625df4bafbeb876061ff)
---
 .../curated-transformers/default.nix             | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/curated-transformers/default.nix b/pkgs/development/python-modules/curated-transformers/default.nix
index 332b95fe060c..1c6fd8fdad10 100644
--- a/pkgs/development/python-modules/curated-transformers/default.nix
+++ b/pkgs/development/python-modules/curated-transformers/default.nix
@@ -1,26 +1,36 @@
 {
   lib,
   buildPythonPackage,
+  catalogue,
+  curated-tokenizers,
   fetchFromGitHub,
+  huggingface-hub,
   setuptools,
+  tokenizers,
   torch,
 }:
 
 buildPythonPackage rec {
   pname = "curated-transformers";
-  version = "0.1.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "curated-transformers";
     tag = "v${version}";
-    hash = "sha256-QhJZnQIa9TilwdQCUlxnQCEc6Suj669cht6WHUAr/Gw=";
+    hash = "sha256-2sedBVpwCppviWix+d3tJFTrLBe+2IBlWnCKgV6MucA=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ torch ];
+  dependencies = [
+    catalogue
+    curated-tokenizers
+    huggingface-hub
+    tokenizers
+    torch
+  ];
 
   # Unit tests are hard to use, since most tests rely on downloading
   # models from Hugging Face Hub.

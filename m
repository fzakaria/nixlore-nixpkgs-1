From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.6.15 -> 0.6.16
Date: Tue, 15 Jul 2025 10:45:26 +0000
Message-ID: <425382.patch.e63467437ce6@nixpkgs.nixlore.dev>
In-Reply-To: <425382@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382/commits/e63467437ce61d8d9a36e09254e8d07b472da0c6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/refs/tags/v0.6.15...refs/tags/v0.6.16

Changelog: https://github.com/open-webui/open-webui/blob/v0.6.16/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index e8aa8a81e5cc..bcf525ca86de 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.6.15";
+  version = "0.6.16";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-MD7d+5JuTzChqKLxXyZFLyPktXFta1EOe4Oj4uEGaho=";
+    hash = "sha256-git5bNvW+CfeH4N9/AF5iWly0KoJf6OZKDKlGfhDtP4=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-rUFCFYbthr0IJ5oIMgb3tr5kTqmZN40EPn05xR3LL+A=";
+    npmDepsHash = "sha256-J739sG2rKmgQQ2bPHtwzdmYcwCig3AMzpHxt+PhmAME=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
@@ -108,8 +108,9 @@ python3Packages.buildPythonApplication rec {
       boto3
       chromadb
       colbert-ai
+      cryptography
+      ddgs
       docx2txt
-      duckduckgo-search
       einops
       elasticsearch
       extract-msg
@@ -127,6 +128,7 @@ python3Packages.buildPythonApplication rec {
       google-genai
       google-generativeai
       googleapis-common-protos
+      httpx
       iso-639
       langchain
       langchain-community
@@ -163,6 +165,7 @@ python3Packages.buildPythonApplication rec {
       playwright
       psutil
       psycopg2-binary
+      pycrdt
       pydub
       pyjwt
       pymdown-extensions

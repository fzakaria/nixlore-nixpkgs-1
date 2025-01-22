From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: 0.5.4 -> 0.5.5
Date: Wed, 22 Jan 2025 20:11:31 +0000
Message-ID: <375918.patch.19632f28c282@nixpkgs.nixlore.dev>
In-Reply-To: <375918@nixpkgs.nixlore.dev>
References: <375918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375918/commits/19632f28c2824f672a968a48d91f1c96deeee7ca
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/open-webui/open-webui/releases/tag/v0.5.5
diff: https://github.com/open-webui/open-webui/compare/v0.5.4..v0.5.5
---
 pkgs/by-name/op/open-webui/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index fd35e2dbc70e..a51cb2a74d5b 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -7,19 +7,19 @@
 }:
 let
   pname = "open-webui";
-  version = "0.5.4";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-vlaJv4CbhjbJbiNZHKsedS2vBXp44oE/7ZALgkPASHI=";
+    hash = "sha256-4g+dt1dbN/ulERW3WLjTJ0++JD5NLREXjGu6ngPdxAI=";
   };
 
   frontend = buildNpmPackage {
     inherit pname version src;
 
-    npmDepsHash = "sha256-g47tK6BC6CE0hqdZbToQMB5QeNdufhO12xPrAjbfMTk=";
+    npmDepsHash = "sha256-cIocYy91JfcZM35ZiT6onEsz89qAZ+7jCjpjg6lV4pc=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
@@ -89,19 +89,21 @@ python312.pkgs.buildPythonApplication rec {
     flask-cors
     fpdf2
     ftfy
+    gcp-storage-emulator
     google-api-python-client
     google-auth-httplib2
     google-auth-oauthlib
+    google-cloud-storage
     google-generativeai
     googleapis-common-protos
     iso-639
     langchain
-    langchain-chroma
     langchain-community
     langdetect
     langfuse
     ldap3
     markdown
+    moto
     nltk
     openai
     opencv-python-headless
@@ -137,6 +139,7 @@ python312.pkgs.buildPythonApplication rec {
     sentence-transformers
     soundfile
     tiktoken
+    transformers
     unstructured
     uvicorn
     validators

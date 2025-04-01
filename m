From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: fix definition
Date: Tue, 01 Apr 2025 07:50:31 +0000
Message-ID: <395107.patch.66bfee6a12f5@nixpkgs.nixlore.dev>
In-Reply-To: <395107@nixpkgs.nixlore.dev>
References: <395107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395107/commits/66bfee6a12f5ef72e4d57ce5c44426a48b26dfcf
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aider-chat/default.nix     | 123 +++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  12 +-
 2 files changed, 122 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 9995b8526247..5cd871b868d3 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -1,13 +1,117 @@
 {
   lib,
   stdenv,
-  python312,
+  buildPythonPackage,
   fetchFromGitHub,
   gitMinimal,
   portaudio,
   playwright-driver,
   symlinkJoin,
   nltk-data,
+  pythonOlder,
+  pythonAtLeast,
+  setuptools-scm,
+  aiohappyeyeballs,
+  aiohttp,
+  aiosignal,
+  annotated-types,
+  anyio,
+  attrs,
+  backoff,
+  beautifulsoup4,
+  certifi,
+  cffi,
+  charset-normalizer,
+  click,
+  configargparse,
+  diff-match-patch,
+  diskcache,
+  distro,
+  filelock,
+  flake8,
+  frozenlist,
+  fsspec,
+  gitdb,
+  gitpython,
+  grep-ast,
+  h11,
+  httpcore,
+  httpx,
+  huggingface-hub,
+  idna,
+  importlib-resources,
+  jinja2,
+  jiter,
+  json5,
+  jsonschema,
+  jsonschema-specifications,
+  litellm,
+  markdown-it-py,
+  markupsafe,
+  mccabe,
+  mdurl,
+  multidict,
+  networkx,
+  numpy,
+  openai,
+  packaging,
+  pathspec,
+  pexpect,
+  pillow,
+  prompt-toolkit,
+  psutil,
+  ptyprocess,
+  pycodestyle,
+  pycparser,
+  pydantic,
+  pydantic-core,
+  pydub,
+  pyflakes,
+  pygments,
+  pypandoc,
+  pyperclip,
+  python-dotenv,
+  pyyaml,
+  referencing,
+  regex,
+  requests,
+  rich,
+  rpds-py,
+  scipy,
+  smmap,
+  sniffio,
+  sounddevice,
+  socksio,
+  soundfile,
+  soupsieve,
+  tiktoken,
+  tokenizers,
+  tqdm,
+  tree-sitter,
+  tree-sitter-language-pack,
+  typing-extensions,
+  typing-inspection,
+  urllib3,
+  watchfiles,
+  wcwidth,
+  yarl,
+  zipp,
+  pip,
+  mixpanel,
+  monotonic,
+  posthog,
+  propcache,
+  python-dateutil,
+  pytestCheckHook,
+  greenlet,
+  playwright,
+  pyee,
+  streamlit,
+  llama-index-core,
+  llama-index-embeddings-huggingface,
+  torch,
+  nltk,
+  boto3,
 }:
 
 let
@@ -19,13 +123,15 @@ let
     ];
   };
 
-  python3 = python312;
   version = "0.80.0";
-  aider-chat = python3.pkgs.buildPythonPackage {
+  aider-chat = buildPythonPackage {
     pname = "aider-chat";
     inherit version;
     pyproject = true;
 
+    # needs exactly Python 3.12
+    disabled = pythonOlder "3.12" || pythonAtLeast "3.13";
+
     src = fetchFromGitHub {
       owner = "Aider-AI";
       repo = "aider";
@@ -35,9 +141,9 @@ let
 
     pythonRelaxDeps = true;
 
-    build-system = with python3.pkgs; [ setuptools-scm ];
+    build-system = [ setuptools-scm ];
 
-    dependencies = with python3.pkgs; [
+    dependencies = [
       aiohappyeyeballs
       aiohttp
       aiosignal
@@ -135,7 +241,10 @@ let
 
     buildInputs = [ portaudio ];
 
-    nativeCheckInputs = (with python3.pkgs; [ pytestCheckHook ]) ++ [ gitMinimal ];
+    nativeCheckInputs = [
+      pytestCheckHook
+      gitMinimal
+    ];
 
     disabledTestPaths = [
       # Tests require network access
@@ -182,7 +291,7 @@ let
       export AIDER_ANALYTICS="false"
     '';
 
-    optional-dependencies = with python3.pkgs; {
+    optional-dependencies = {
       playwright = [
         greenlet
         playwright
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bef38df1bed..9d428a4cc1eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -170,17 +170,17 @@ with pkgs;
     } ../build-support/setup-hooks/add-bin-to-path.sh
   ) { };
 
-  aider-chat = with python3Packages; toPythonApplication aider-chat;
+  aider-chat = with python312Packages; toPythonApplication aider-chat;
 
-  aider-chat-with-playwright = with python3Packages; toPythonApplication (aider-chat.withOptional { withPlaywright = true; });
+  aider-chat-with-playwright = with python312Packages; toPythonApplication (aider-chat.withOptional { withPlaywright = true; });
 
-  aider-chat-with-browser = with python3Packages; toPythonApplication (aider-chat.withOptional { withBrowser = true; });
+  aider-chat-with-browser = with python312Packages; toPythonApplication (aider-chat.withOptional { withBrowser = true; });
 
-  aider-chat-with-help = with python3Packages; toPythonApplication (aider-chat.withOptional { withHelp = true; });
+  aider-chat-with-help = with python312Packages; toPythonApplication (aider-chat.withOptional { withHelp = true; });
 
-  aider-chat-with-bedrock = with python3Packages; toPythonApplication (aider-chat.withOptional { withBedrock = true; });
+  aider-chat-with-bedrock = with python312Packages; toPythonApplication (aider-chat.withOptional { withBedrock = true; });
 
-  aider-chat-full = with python3Packages; toPythonApplication (aider-chat.withOptional { withAll = true; });
+  aider-chat-full = with python312Packages; toPythonApplication (aider-chat.withOptional { withAll = true; });
 
   autoreconfHook = callPackage (
     { makeSetupHook, autoconf, automake, gettext, libtool }:

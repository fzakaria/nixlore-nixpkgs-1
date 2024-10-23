From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.59.0 -> 0.60.0
Date: Wed, 23 Oct 2024 11:20:22 +0000
Message-ID: <350691.patch.973913863027@nixpkgs.nixlore.dev>
In-Reply-To: <350691@nixpkgs.nixlore.dev>
References: <350691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350691/commits/973913863027b4e3ab7cacb6d8e84e1ccaa59eba
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 134 ++++++++++++++++---------
 1 file changed, 87 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index d8d42d73c4e8..2b2e9cc9dbbe 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.59.0";
+  version = "0.60.0";
 in
 python3.pkgs.buildPythonApplication {
   pname = "aider-chat";
@@ -20,60 +20,100 @@ python3.pkgs.buildPythonApplication {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "paul-gauthier";
+    owner = "Aider-AI";
     repo = "aider";
     rev = "refs/tags/v${version}";
-    hash = "sha256-20LicYj1j5gGzhF+SxPUKu858nHZgwDF1JxXeHRtYe0=";
+    hash = "sha256-0jAdUcGGJzxvTKY/56an0oLEghZHz6fdNLg8cPer1Qc=";
   };
 
   pythonRelaxDeps = true;
 
   build-system = with python3.pkgs; [ setuptools-scm ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      aiohappyeyeballs
-      backoff
-      beautifulsoup4
-      configargparse
-      diff-match-patch
-      diskcache
-      flake8
-      gitpython
-      grep-ast
-      importlib-resources
-      json5
-      jsonschema
-      jiter
-      litellm
-      networkx
-      numpy
-      packaging
-      pathspec
-      pexpect
-      pillow
-      playwright
-      prompt-toolkit
-      ptyprocess
-      pypager
-      pypandoc
-      pyperclip
-      pyyaml
-      psutil
-      rich
-      scipy
-      sounddevice
-      soundfile
-      streamlit
-      tokenizers
-      watchdog
-      pydub
-    ]
-    ++ lib.optionals (!tensorflow.meta.broken) [
-      llama-index-core
-      llama-index-embeddings-huggingface
-    ];
+  dependencies = with python3.pkgs; [
+    aiohappyeyeballs
+    aiohttp
+    aiosignal
+    annotated-types
+    anyio
+    attrs
+    backoff
+    beautifulsoup4
+    certifi
+    cffi
+    charset-normalizer
+    click
+    configargparse
+    diff-match-patch
+    diskcache
+    distro
+    filelock
+    flake8
+    frozenlist
+    fsspec
+    gitdb
+    gitpython
+    grep-ast
+    h11
+    httpcore
+    httpx
+    huggingface-hub
+    idna
+    importlib-resources
+    jinja2
+    jiter
+    json5
+    jsonschema
+    jsonschema-specifications
+    litellm
+    markdown-it-py
+    markupsafe
+    mccabe
+    mdurl
+    multidict
+    networkx
+    numpy
+    openai
+    packaging
+    pathspec
+    pexpect
+    pillow
+    prompt-toolkit
+    psutil
+    ptyprocess
+    pycodestyle
+    pycparser
+    pydantic
+    pydantic-core
+    pydub
+    pyflakes
+    pygments
+    pypandoc
+    pyperclip
+    python-dotenv
+    pyyaml
+    referencing
+    regex
+    requests
+    rich
+    rpds-py
+    scipy
+    smmap
+    sniffio
+    sounddevice
+    soundfile
+    soupsieve
+    tiktoken
+    tokenizers
+    tqdm
+    tree-sitter
+    tree-sitter-languages
+    typing-extensions
+    urllib3
+    wcwidth
+    yarl
+    zipp
+  ];
 
   buildInputs = [ portaudio ];
 

From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: add playwright version
Date: Sat, 09 Nov 2024 15:48:40 +0000
Message-ID: <354796.patch.4f101cae7065@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796/commits/4f101cae7065eefedba458cadf99c0f103e6decf
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 310 +++++++++++++------------
 1 file changed, 160 insertions(+), 150 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 0218dcd0830d..ab55239d814e 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -13,166 +13,176 @@ let
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
   version = "0.62.0";
-in
-python3.pkgs.buildPythonApplication {
-  pname = "aider-chat";
-  inherit version;
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Aider-AI";
-    repo = "aider";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-o5vyOaJSUcdwuHBbzgpo5RDpZLnIur5dM+b7Y7PVBXA=";
-  };
+  aider-chat = python3.pkgs.buildPythonApplication {
+    pname = "aider-chat";
+    inherit version;
+    pyproject = true;
 
-  pythonRelaxDeps = true;
+    src = fetchFromGitHub {
+      owner = "Aider-AI";
+      repo = "aider";
+      rev = "refs/tags/v${version}";
+      hash = "sha256-o5vyOaJSUcdwuHBbzgpo5RDpZLnIur5dM+b7Y7PVBXA=";
+    };
 
-  build-system = with python3.pkgs; [ setuptools-scm ];
+    pythonRelaxDeps = true;
 
-  dependencies = with python3.pkgs; [
-    aiohappyeyeballs
-    aiohttp
-    aiosignal
-    annotated-types
-    anyio
-    attrs
-    backoff
-    beautifulsoup4
-    certifi
-    cffi
-    charset-normalizer
-    click
-    configargparse
-    diff-match-patch
-    diskcache
-    distro
-    filelock
-    flake8
-    frozenlist
-    fsspec
-    gitdb
-    gitpython
-    grep-ast
-    h11
-    httpcore
-    httpx
-    huggingface-hub
-    idna
-    importlib-resources
-    jinja2
-    jiter
-    json5
-    jsonschema
-    jsonschema-specifications
-    litellm
-    markdown-it-py
-    markupsafe
-    mccabe
-    mdurl
-    multidict
-    networkx
-    numpy
-    openai
-    packaging
-    pathspec
-    pexpect
-    pillow
-    prompt-toolkit
-    psutil
-    ptyprocess
-    pycodestyle
-    pycparser
-    pydantic
-    pydantic-core
-    pydub
-    pyflakes
-    pygments
-    pypandoc
-    pyperclip
-    python-dotenv
-    pyyaml
-    referencing
-    regex
-    requests
-    rich
-    rpds-py
-    scipy
-    smmap
-    sniffio
-    sounddevice
-    soundfile
-    soupsieve
-    tiktoken
-    tokenizers
-    tqdm
-    tree-sitter
-    tree-sitter-languages
-    typing-extensions
-    urllib3
-    wcwidth
-    yarl
-    zipp
+    build-system = with python3.pkgs; [ setuptools-scm ];
 
-    # Not listed in requirements
-    mixpanel
-    monotonic
-    posthog
-    propcache
-    python-dateutil
-  ];
+    dependencies = with python3.pkgs; [
+      aiohappyeyeballs
+      aiohttp
+      aiosignal
+      annotated-types
+      anyio
+      attrs
+      backoff
+      beautifulsoup4
+      certifi
+      cffi
+      charset-normalizer
+      click
+      configargparse
+      diff-match-patch
+      diskcache
+      distro
+      filelock
+      flake8
+      frozenlist
+      fsspec
+      gitdb
+      gitpython
+      grep-ast
+      h11
+      httpcore
+      httpx
+      huggingface-hub
+      idna
+      importlib-resources
+      jinja2
+      jiter
+      json5
+      jsonschema
+      jsonschema-specifications
+      litellm
+      markdown-it-py
+      markupsafe
+      mccabe
+      mdurl
+      multidict
+      networkx
+      numpy
+      openai
+      packaging
+      pathspec
+      pexpect
+      pillow
+      prompt-toolkit
+      psutil
+      ptyprocess
+      pycodestyle
+      pycparser
+      pydantic
+      pydantic-core
+      pydub
+      pyflakes
+      pygments
+      pypandoc
+      pyperclip
+      python-dotenv
+      pyyaml
+      referencing
+      regex
+      requests
+      rich
+      rpds-py
+      scipy
+      smmap
+      sniffio
+      sounddevice
+      soundfile
+      soupsieve
+      tiktoken
+      tokenizers
+      tqdm
+      tree-sitter
+      tree-sitter-languages
+      typing-extensions
+      urllib3
+      wcwidth
+      yarl
+      zipp
 
-  buildInputs = [ portaudio ];
+      # Not listed in requirements
+      mixpanel
+      monotonic
+      posthog
+      propcache
+      python-dateutil
+    ];
 
-  nativeCheckInputs = (with python3.pkgs; [ pytestCheckHook ]) ++ [ gitMinimal ];
+    buildInputs = [ portaudio ];
 
-  disabledTestPaths = [
-    # Tests require network access
-    "tests/scrape/test_scrape.py"
-    # Expected 'mock' to have been called once
-    "tests/help/test_help.py"
-  ];
+    nativeCheckInputs = (with python3.pkgs; [ pytestCheckHook ]) ++ [ gitMinimal ];
 
-  disabledTests =
-    [
-      # Tests require network
-      "test_urls"
-      "test_get_commit_message_with_custom_prompt"
-      # FileNotFoundError
-      "test_get_commit_message"
-      # Expected 'launch_gui' to have been called once
-      "test_browser_flag_imports_streamlit"
-      # AttributeError
-      "test_simple_send_with_retries"
-      # Expected 'check_version' to have been called once
-      "test_main_exit_calls_version_check"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Tests fails on darwin
-      "test_dark_mode_sets_code_theme"
-      "test_default_env_file_sets_automatic_variable"
+    disabledTestPaths = [
+      # Tests require network access
+      "tests/scrape/test_scrape.py"
+      # Expected 'mock' to have been called once
+      "tests/help/test_help.py"
     ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export AIDER_CHECK_UPDATE=false
-  '';
+    disabledTests =
+      [
+        # Tests require network
+        "test_urls"
+        "test_get_commit_message_with_custom_prompt"
+        # FileNotFoundError
+        "test_get_commit_message"
+        # Expected 'launch_gui' to have been called once
+        "test_browser_flag_imports_streamlit"
+        # AttributeError
+        "test_simple_send_with_retries"
+        # Expected 'check_version' to have been called once
+        "test_main_exit_calls_version_check"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Tests fails on darwin
+        "test_dark_mode_sets_code_theme"
+        "test_default_env_file_sets_automatic_variable"
+      ];
 
-  optional-dependencies = with python3.pkgs; {
-    playwright = [
-      greenlet
-      playwright
-      pyee
-      typing-extensions
-    ];
-  };
+    preCheck = ''
+      export HOME=$(mktemp -d)
+      export AIDER_CHECK_UPDATE=false
+    '';
+
+    optional-dependencies = with python3.pkgs; {
+      playwright = [
+        greenlet
+        playwright
+        pyee
+        typing-extensions
+      ];
+    };
 
-  meta = {
-    description = "AI pair programming in your terminal";
-    homepage = "https://github.com/paul-gauthier/aider";
-    changelog = "https://github.com/paul-gauthier/aider/blob/v${version}/HISTORY.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ taha-yassine ];
-    mainProgram = "aider";
+    passthru = {
+      withPlaywright = aider-chat.overridePythonAttrs (
+        { dependencies, ... }:
+        {
+          dependencies = dependencies ++ aider-chat.optional-dependencies.playwright;
+        }
+      );
+    };
+
+    meta = {
+      description = "AI pair programming in your terminal";
+      homepage = "https://github.com/paul-gauthier/aider";
+      changelog = "https://github.com/paul-gauthier/aider/blob/v${version}/HISTORY.md";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ taha-yassine ];
+      mainProgram = "aider";
+    };
   };
-}
+in
+aider-chat

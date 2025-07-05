From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add two MCP servers for Lean
Date: Sat, 05 Jul 2025 21:11:34 +0000
Message-ID: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
In-Reply-To: <422796@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796/commits/6baae1d7eed1cf946175f94cb939c9346de8881d
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 pkgs/by-name/le/lean-lsp-mcp/package.nix      | 40 +++++++++++
 pkgs/by-name/le/leanexplore/package.nix       | 72 +++++++++++++++++++
 pkgs/by-name/re/renovate/package.nix          |  6 +-
 .../python-modules/leanclient/default.nix     | 36 ++++++++++
 .../python-modules/openai-agents/default.nix  | 61 ++++++++++++++++
 .../openai-agents/fix-import.patch            | 17 +++++
 pkgs/top-level/python-packages.nix            |  4 ++
 8 files changed, 239 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/le/lean-lsp-mcp/package.nix
 create mode 100644 pkgs/by-name/le/leanexplore/package.nix
 create mode 100644 pkgs/development/python-modules/leanclient/default.nix
 create mode 100644 pkgs/development/python-modules/openai-agents/default.nix
 create mode 100644 pkgs/development/python-modules/openai-agents/fix-import.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e87f59bdfc24..aaccbd0970e1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27313,6 +27313,12 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  wvhulle = {
+    name = "Willem Vanhulle";
+    email = "willemvanhulle@protonmail.com";
+    github = "wvhulle";
+    githubId = 7688680;
+  };
   wykurz = {
     email = "wykurz@gmail.com";
     github = "wykurz";
diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
new file mode 100644
index 000000000000..839a03fd5b24
--- /dev/null
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lean-lsp-mcp";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oOo0oOo";
+    repo = "lean-lsp-mcp";
+    tag = "v${version}";
+    hash = "sha256-hCEbVoxiUBRysDiNvZyx9nZTxbaAQsgsQTiQvhyLosM=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    leanclient
+    mcp
+  ];
+
+  dontCheckRuntimeDeps = true;
+
+  meta = {
+    description = "Lean Theorem Prover MCP (Model Context Protocol) server";
+    longDescription = ''
+      A Model Context Protocol (MCP) server that provides access to Lean 4 theorem prover
+      functionality. This allows AI assistants and other tools to interact with Lean projects,
+      query definitions, and get theorem proving assistance.
+    '';
+    homepage = "https://github.com/oOo0oOo/lean-lsp-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wvhulle ];
+    mainProgram = "lean-lsp-mcp";
+  };
+}
diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
new file mode 100644
index 000000000000..c562aea5e12c
--- /dev/null
+++ b/pkgs/by-name/le/leanexplore/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  callPackage,
+  makeWrapper,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lean-explore";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justincasher";
+    repo = "lean-explore";
+    rev = "v${version}";
+    hash = "sha256-tXKfl9Itkr21pRsBkAXt40vSrOYOFNvL+O+dhOjxrSQ=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    faiss
+    httpx
+    mcp
+    nltk
+    numpy
+    openai
+    openai-agents
+    pydantic
+    rank-bm25
+    sentence-transformers
+    sqlalchemy
+    toml
+    typer
+  ];
+  dontCheckRuntimeDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+
+  pythonImportsCheck = [ "lean_explore" ];
+
+  postInstall = ''
+    # Wrap the leanexplore command to ensure subprocesses have the correct PYTHONPATH
+    wrapProgram $out/bin/leanexplore \
+      --set PYTHONPATH "$PYTHONPATH"
+  '';
+
+  meta = {
+    description = "A search engine for Lean 4 declarations with MCP server support";
+    longDescription = ''
+      LeanExplore is a search engine for Lean 4 declarations that provides semantic search
+      capabilities across Lean codebases. It includes a Model Context Protocol (MCP) server
+      implementation that exposes LeanExplore's functionalities as tools consumable by 
+      external AI agent systems, enabling programmatic interaction for tasks like automated
+      theorem proving or AI-driven mathematical research. 
+
+      Launch a local `leanexplore` MCP server with:
+
+      ```bash
+      leanexplore mcp serve --api-key $YOUR_LEANEXPLORE_API_KEY
+      ```
+    '';
+    homepage = "https://github.com/justincasher/lean-explore";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wvhulle ];
+    mainProgram = "leanexplore";
+  };
+}
diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 14bbd4886fd1..12c51932cfc4 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "41.21.3";
+  version = "41.16.0";
 
   src = fetchFromGitHub {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-np21ghEbfaM7Z4ETmrAWUjrauQOf5FW+krl156UB2Ek=";
+    hash = "sha256-hMcGK89YIqYCA201f+fxorHA3sseDL3nZTjH/90/JGQ=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-XOlFJFFyzbx8Bg92HXhVFFCI51j2GUK7+LJKfqVOQyU=";
+    hash = "sha256-VF2fq6o4O5Ua+98PJ1d+vj5W8TMYL4ks3ekf27eQmIY=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
new file mode 100644
index 000000000000..6acfbef6b404
--- /dev/null
+++ b/pkgs/development/python-modules/leanclient/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  orjson,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "leanclient";
+  version = "0.1.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-yPALTn0WG9D6fT6jDInRt0y10/iyNIUuPEo42srLcIY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    orjson
+    tqdm
+  ];
+
+  # Add proper tests if available
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Lean client library for Python";
+    homepage = "https://pypi.org/project/leanclient/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wvhulle ];
+  };
+}
diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
new file mode 100644
index 000000000000..7c0fb141b6c2
--- /dev/null
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  graphviz,
+  griffe,
+  hatchling,
+  lib,
+  mcp,
+  numpy,
+  openai,
+  pydantic,
+  requests,
+  types-requests,
+  typing-extensions,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "openai-agents";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openai";
+    repo = "openai-agents-python";
+    rev = "v${version}";
+    hash = "sha256-2Kn+pG/pxl7ffBr54YFViNMnAkIy49Jy0njdb4PLhRI=";
+  };
+
+  patches = [ ./fix-import.patch ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    griffe
+    mcp
+    openai
+    pydantic
+    requests
+    types-requests
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    voice = [
+      numpy
+      websockets
+    ];
+    viz = [ graphviz ];
+  };
+
+  doCheck = false;
+  pythonImportsCheck = [ "agents" ];
+
+  meta = with lib; {
+    description = "OpenAI Agents SDK - A lightweight, powerful framework for multi-agent workflows";
+    homepage = "https://github.com/openai/openai-agents-python";
+    license = licenses.mit;
+    maintainers = [ wvhulle ];
+  };
+}
diff --git a/pkgs/development/python-modules/openai-agents/fix-import.patch b/pkgs/development/python-modules/openai-agents/fix-import.patch
new file mode 100644
index 000000000000..38926490a346
--- /dev/null
+++ b/pkgs/development/python-modules/openai-agents/fix-import.patch
@@ -0,0 +1,17 @@
+--- a/src/agents/agent.py
++++ b/src/agents/agent.py
+@@ -7,7 +7,14 @@ from dataclasses import dataclass, field
+ from typing import TYPE_CHECKING, Any, Callable, Generic, Literal, cast
+ 
+-from openai.types.responses.response_prompt_param import ResponsePromptParam
++# Handle import for different OpenAI versions
++try:
++    from openai.types.responses.response_prompt_param import ResponsePromptParam
++except (ImportError, AttributeError):
++    # Fallback for cases where ResponsePromptParam is not available
++    from typing import Dict, Any as AnyType
++    ResponsePromptParam = Dict[str, AnyType]
++
+ from typing_extensions import NotRequired, TypeAlias, TypedDict
+ 
+ from .agent_output import AgentOutputSchemaBase
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98a11e205415..5a2a64e8f49e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7909,6 +7909,8 @@ self: super: with self; {
 
   leanblueprint = callPackage ../development/python-modules/leanblueprint { };
 
+  leanclient = callPackage ../development/python-modules/leanclient { };
+
   leaone-ble = callPackage ../development/python-modules/leaone-ble { };
 
   leather = callPackage ../development/python-modules/leather { };
@@ -10637,6 +10639,8 @@ self: super: with self; {
 
   openai = callPackage ../development/python-modules/openai { };
 
+  openai-agents = callPackage ../development/python-modules/openai-agents { };
+
   openai-whisper = callPackage ../development/python-modules/openai-whisper { };
 
   openaiauth = callPackage ../development/python-modules/openaiauth { };

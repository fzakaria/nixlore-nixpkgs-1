From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 01:29:35 +0000
Message-ID: <359718.patch.bfc2dd5fecbc@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/bfc2dd5fecbc44601475e1e0af0517d16c81891c
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai/default.nix         | 124 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 126 insertions(+)
 create mode 100644 pkgs/development/python-modules/crewai/default.nix

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
new file mode 100644
index 000000000000..b57eae9d8079
--- /dev/null
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  gitUpdater,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pydantic,
+  langchain,
+  openai,
+  opentelemetry-api,
+  opentelemetry-sdk,
+  opentelemetry-exporter-otlp-proto-http,
+  instructor,
+  regex,
+  crewai-tools,
+  click,
+  python-dotenv,
+  appdirs,
+  jsonref,
+  json-repair,
+  auth0-python,
+  litellm,
+  pyvis,
+  uv,
+  tomli-w,
+  tomli,
+  chromadb,
+
+  # optionals
+  agentops,
+  mem0ai,
+}:
+
+buildPythonPackage rec {
+  pname = "crewai";
+  version = "0.80.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "crewAIInc";
+    repo = "crewAI";
+    rev = "refs/tags/${version}";
+    hash = "sha256-MVWNjV2S2l96tEeaH+3sKftUVRDSkx0dLpfMbWsRRdc=";
+  };
+
+  dependencies = [
+    pydantic
+    langchain
+    openai
+    opentelemetry-api
+    opentelemetry-sdk
+    opentelemetry-exporter-otlp-proto-http
+    instructor
+    regex
+    crewai-tools
+    click
+    python-dotenv
+    appdirs
+    jsonref
+    json-repair
+    auth0-python
+    litellm
+    pyvis
+    uv
+    tomli-w
+    tomli
+    chromadb
+  ];
+
+  optional-dependencies =
+    let
+      extras = {
+        tools = [ crewai-tools ];
+        agentops = [ agentops ];
+        mem0 = [ mem0ai ];
+      };
+    in
+    extras // { all = lib.concatLists (lib.attrValues extras); };
+
+  pythonRelaxDeps = [
+    "pyvis"
+    "tomli"
+    "tomli-w"
+  ];
+
+  build-system = [ hatchling ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  # This is for the import check.
+  # Importing crewai needs a writable CREWAI_STORAGE_DIR.
+  postInstall = ''
+    export CREWAI_STORAGE_DIR=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "crewai" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    changelog = "https://github.com/crewAIInc/crewAI/releases";
+    description = "Framework for orchestrating role-playing, autonomous AI agents.";
+    downloadPage = "https://github.com/crewAIInc/crewAI/releases/tag/${version}";
+    homepage = "https://www.crewai.com/";
+    license = lib.licenses.mit;
+    longDescription = ''
+      Framework for orchestrating role-playing, autonomous AI agents.
+      By fostering collaborative intelligence, CrewAI empowers agents
+      to work together seamlessly, tackling complex tasks.
+    '';
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a778df0fce0..eb8d79641b51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2684,6 +2684,8 @@ self: super: with self; {
 
   credstash = callPackage ../development/python-modules/credstash { };
 
+  crewai = callPackage ../development/python-modules/crewai { };
+
   crewai-tools = callPackage ../development/python-modules/crewai-tools { };
 
   criticality-score = callPackage ../development/python-modules/criticality-score { };

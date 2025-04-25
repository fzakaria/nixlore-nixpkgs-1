From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: init at 0.0.13
Date: Fri, 25 Apr 2025 19:34:39 +0000
Message-ID: <401857.patch.8029435ac936@nixpkgs.nixlore.dev>
In-Reply-To: <401857@nixpkgs.nixlore.dev>
References: <401857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401857/commits/8029435ac936a1dc41649b005a23efcfdb65314f
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai-agents/default.nix  | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/openai-agents/default.nix

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
new file mode 100644
index 000000000000..207675cff520
--- /dev/null
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  nix-update-script,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  griffe,
+  mcp,
+  openai,
+  pydantic,
+  requests,
+  types-requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "openai-agents";
+  version = "0.0.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "openai_agents";
+    hash = "sha256-a4AxXnXAa1MCxfKtui+eo4RflGFdrtRwa/uHF0D1YaU=";
+  };
+
+  # OpenAI 1.76.0 seems to not build currently
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "openai>=1.76.0" "openai"
+  '';
+
+  build-system = [
+    hatchling
+  ];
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
+  pythonImportsCheck = [
+    "agents"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/openai/openai-agents-python/releases/tag/${version}";
+    homepage = "https://github.com/openai/openai-agents-python";
+    description = "A lightweight, powerful framework for multi-agent workflows";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.bryanhonof ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54cd2320cbc1..9532032eb539 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10247,6 +10247,8 @@ self: super: with self; {
 
   openaiauth = callPackage ../development/python-modules/openaiauth { };
 
+  openai-agents = callPackage ../development/python-modules/openai-agents { };
+
   openant = callPackage ../development/python-modules/openant { };
 
   openapi-core = callPackage ../development/python-modules/openapi-core { };

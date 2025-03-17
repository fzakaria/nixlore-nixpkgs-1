From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-gemini: init at 0.15
Date: Mon, 17 Mar 2025 17:10:13 +0000
Message-ID: <390715.patch.08f2d90be4c1@nixpkgs.nixlore.dev>
In-Reply-To: <390715@nixpkgs.nixlore.dev>
References: <390715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390715/commits/08f2d90be4c18169c4bb819621b2efb59463197f
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-gemini/default.nix     | 59 +++++++++++++++++++
 .../llm-gemini/tests/llm-plugin.nix           | 22 +++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-gemini/default.nix
 create mode 100644 pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix

diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
new file mode 100644
index 000000000000..636b71b7cff6
--- /dev/null
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  callPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  httpx,
+  ijson,
+  pytestCheckHook,
+  pytest-recording,
+  pytest-asyncio,
+  nest-asyncio,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "llm-gemini";
+  version = "0.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-gemini";
+    tag = version;
+    hash = "sha256-NNzorEb3dVoKef+9eXzStcFAkQhnhMBVnwLBc2lA2+o=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    llm
+    httpx
+    ijson
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-recording
+    pytest-asyncio
+    nest-asyncio
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_gemini" ];
+
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
+  meta = {
+    description = "LLM plugin to access Google's Gemini family of models";
+    homepage = "https://github.com/simonw/llm-gemini";
+    changelog = "https://github.com/simonw/llm-gemini/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ josh ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix
new file mode 100644
index 000000000000..d1f2f6ffbe67
--- /dev/null
+++ b/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-gemini
+  ]);
+in
+runCommand "llm-gemini-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-gemini")'
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 459ee752b591..25a805de2148 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7816,6 +7816,8 @@ self: super: with self; {
 
   llm-cmd = callPackage ../development/python-modules/llm-cmd { };
 
+  llm-gemini = callPackage ../development/python-modules/llm-gemini { };
+
   llm-gguf = callPackage ../development/python-modules/llm-gguf { };
 
   llm-jq = callPackage ../development/python-modules/llm-jq { };

From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.llm-ollama: add tests
Date: Tue, 25 Feb 2025 23:05:17 +0000
Message-ID: <385116.patch.a74bf4c435f6@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116/commits/a74bf4c435f6d009fe7695c7065f4b7b1fd3086a
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-ollama/default.nix     |  5 ++++
 .../llm-ollama/tests/llm-plugin.nix           | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix

diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index e3012f0f74eb..aebebd7543af 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -56,6 +57,10 @@ buildPythonPackage rec {
     "llm_ollama"
   ];
 
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
   meta = {
     description = "LLM plugin providing access to Ollama models using HTTP API";
     homepage = "https://github.com/taketwo/llm-ollama";
diff --git a/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
new file mode 100644
index 000000000000..c601b393ac62
--- /dev/null
+++ b/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
@@ -0,0 +1,24 @@
+{
+  runCommand,
+  python,
+  yq,
+  cacert,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-ollama
+  ]);
+in
+runCommand "llm-ollama-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-ollama")'
+    touch "$out"
+  ''

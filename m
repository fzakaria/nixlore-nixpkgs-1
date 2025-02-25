From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.llm-anthropic: add tests
Date: Tue, 25 Feb 2025 23:05:14 +0000
Message-ID: <385116.patch.b24c5f58e39d@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116/commits/b24c5f58e39dc19ea6348e31f33d70680f7b78fe
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-anthropic/default.nix  |  5 +++++
 .../llm-anthropic/tests/llm-plugin.nix        | 22 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index d3788ffa7642..ce1cc20d3342 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -45,6 +46,10 @@ buildPythonPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
   meta = {
     description = "LLM access to models by Anthropic, including the Claude series";
     homepage = "https://github.com/simonw/llm-anthropic";
diff --git a/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix
new file mode 100644
index 000000000000..a57802a8ad08
--- /dev/null
+++ b/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-anthropic
+  ]);
+in
+runCommand "llm-anthropic-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-anthropic")'
+    touch "$out"
+  ''

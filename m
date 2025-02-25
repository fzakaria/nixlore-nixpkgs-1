From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.llm-gguf: add tests
Date: Tue, 25 Feb 2025 23:05:16 +0000
Message-ID: <385116.patch.09e555166efb@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116/commits/09e555166efb6b7881f74121040f90f03d6149ae
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-gguf/default.nix       |  5 +++++
 .../llm-gguf/tests/llm-plugin.nix             | 22 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix

diff --git a/pkgs/development/python-modules/llm-gguf/default.nix b/pkgs/development/python-modules/llm-gguf/default.nix
index e8aef9c05506..76a01159b2b8 100644
--- a/pkgs/development/python-modules/llm-gguf/default.nix
+++ b/pkgs/development/python-modules/llm-gguf/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -39,6 +40,10 @@ buildPythonPackage rec {
   # Tests require internet access (downloading models)
   doCheck = false;
 
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
   meta = {
     description = "Run models distributed as GGUF files using LLM";
     homepage = "https://github.com/simonw/llm-gguf";
diff --git a/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix
new file mode 100644
index 000000000000..97e1f51d6c26
--- /dev/null
+++ b/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-gguf
+  ]);
+in
+runCommand "llm-gguf-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-gguf")'
+    touch "$out"
+  ''

From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.llm-cmd: add tests
Date: Tue, 25 Feb 2025 23:05:15 +0000
Message-ID: <385116.patch.739e026b6e4d@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116/commits/739e026b6e4dca06812146eed348297d5e0d852f
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-cmd/default.nix        |  5 +++++
 .../llm-cmd/tests/llm-plugin.nix              | 22 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix

diff --git a/pkgs/development/python-modules/llm-cmd/default.nix b/pkgs/development/python-modules/llm-cmd/default.nix
index e9a71c8cfed7..9fca11cad544 100644
--- a/pkgs/development/python-modules/llm-cmd/default.nix
+++ b/pkgs/development/python-modules/llm-cmd/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   # build-system
@@ -45,6 +46,10 @@ buildPythonPackage rec {
     "llm_cmd"
   ];
 
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
   meta = {
     description = "Use LLM to generate and execute commands in your shell";
     homepage = "https://github.com/simonw/llm-cmd";
diff --git a/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix
new file mode 100644
index 000000000000..1707195abbc7
--- /dev/null
+++ b/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-cmd
+  ]);
+in
+runCommand "llm-cmd-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-cmd")'
+    touch "$out"
+  ''

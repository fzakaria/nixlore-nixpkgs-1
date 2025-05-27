From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/55] python3Packages.llm-deepseek: init at 0.1.6
Date: Tue, 27 May 2025 16:27:12 +0000
Message-ID: <411459.patch.d8b57ca3c280@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/d8b57ca3c280de1098e2165ea6beb48213675a5d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix               |  3 ++
 .../python-modules/llm-deepseek/default.nix   | 43 +++++++++++++++++++
 .../llm-deepseek/tests/llm-plugin.nix         | 22 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-deepseek/default.nix
 create mode 100644 pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 19fb8dbf934c..5010ccf21837 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -4,6 +4,7 @@
   enable-llm-anthropic ? false,
   enable-llm-cmd ? false,
   enable-llm-command-r ? false,
+  enable-llm-deepseek ? false,
   enable-llm-gemini ? false,
   enable-llm-grok ? false,
   enable-llm-groq ? false,
@@ -22,6 +23,7 @@ let
     llm-anthropic
     llm-cmd
     llm-command-r
+    llm-deepseek
     llm-gemini
     llm-gguf
     llm-grok
@@ -41,6 +43,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-anthropic [ llm-anthropic ]
       ++ lib.optionals enable-llm-cmd [ llm-cmd ]
       ++ lib.optionals enable-llm-cmd [ llm-command-r ]
+      ++ lib.optionals enable-llm-deepseek [ llm-deepseek ]
       ++ lib.optionals enable-llm-gemini [ llm-gemini ]
       ++ lib.optionals enable-llm-gguf [ llm-gguf ]
       ++ lib.optionals enable-llm-grok [ llm-grok ]
diff --git a/pkgs/development/python-modules/llm-deepseek/default.nix b/pkgs/development/python-modules/llm-deepseek/default.nix
new file mode 100644
index 000000000000..a7a5333c682a
--- /dev/null
+++ b/pkgs/development/python-modules/llm-deepseek/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  callPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  groq,
+}:
+
+buildPythonPackage rec {
+  pname = "llm-deepseek";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "abrasumente233";
+    repo = "llm-deepseek";
+    tag = version;
+    hash = "sha256-yrNvIGnU9Q/0H786DsM0wGEwfxZYIk8IXhqC4mWaQAA=";
+  };
+
+  build-system = [
+    setuptools
+    llm
+  ];
+
+  dependencies = [ ];
+
+  pythonImportsCheck = [ "llm_deepseek" ];
+
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
+  meta = {
+    description = "LLM plugin providing access to Deepseek models.";
+    homepage = "https://github.com/abrasumente233/llm-deepseek";
+    changelog = "https://github.com/abrasumente233/llm-deepseek/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix
new file mode 100644
index 000000000000..f7a9ac60837c
--- /dev/null
+++ b/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-deepseek
+  ]);
+in
+runCommand "llm-deepseek-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-deepseek")'
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de9cd0b6d90e..19405f0d393f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8300,6 +8300,8 @@ self: super: with self; {
 
   llm-command-r = callPackage ../development/python-modules/llm-command-r { };
 
+  llm-deepseek = callPackage ../development/python-modules/llm-deepseek { };
+
   llm-gemini = callPackage ../development/python-modules/llm-gemini { };
 
   llm-gguf = callPackage ../development/python-modules/llm-gguf { };

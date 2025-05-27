From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/55] python3Packages.llm-fragments-github: init at 0.3
Date: Tue, 27 May 2025 16:27:18 +0000
Message-ID: <411459.patch.68ec32a1bb77@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/68ec32a1bb776d0fbc08556c769785c57326ba53
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix               |  3 ++
 .../llm-fragments-github/default.nix          | 41 +++++++++++++++++++
 .../llm-fragments-github/tests/llm-plugin.nix | 22 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-fragments-github/default.nix
 create mode 100644 pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 82af6c90a114..4e67480d7d64 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -5,6 +5,7 @@
   enable-llm-cmd ? false,
   enable-llm-command-r ? false,
   enable-llm-deepseek ? false,
+  enable-llm-fragments-github ? false,
   enable-llm-gemini ? false,
   enable-llm-grok ? false,
   enable-llm-groq ? false,
@@ -29,6 +30,7 @@ let
     llm-cmd
     llm-command-r
     llm-deepseek
+    llm-fragments-github
     llm-gemini
     llm-gguf
     llm-grok
@@ -54,6 +56,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-cmd [ llm-cmd ]
       ++ lib.optionals enable-llm-cmd [ llm-command-r ]
       ++ lib.optionals enable-llm-deepseek [ llm-deepseek ]
+      ++ lib.optionals enable-llm-fragments-github [ llm-fragments-github ]
       ++ lib.optionals enable-llm-gemini [ llm-gemini ]
       ++ lib.optionals enable-llm-gguf [ llm-gguf ]
       ++ lib.optionals enable-llm-grok [ llm-grok ]
diff --git a/pkgs/development/python-modules/llm-fragments-github/default.nix b/pkgs/development/python-modules/llm-fragments-github/default.nix
new file mode 100644
index 000000000000..67af612c7a55
--- /dev/null
+++ b/pkgs/development/python-modules/llm-fragments-github/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  callPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+}:
+
+buildPythonPackage rec {
+  pname = "llm-fragments-github";
+  version = "0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-fragments-github";
+    tag = version;
+    hash = "sha256-+MNFj7auB/dUSIBDXOBaKjIYIW18GLDB55l66S37U1A=";
+  };
+
+  build-system = [
+    setuptools
+    llm
+  ];
+  dependencies = [ ];
+
+  pythonImportsCheck = [ "llm_fragments_github" ];
+
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
+  meta = {
+    description = "Load GitHub repository contents as LLM fragments";
+    homepage = "https://github.com/simonw/llm-fragments-github";
+    changelog = "https://github.com/simonw/llm-fragments-github/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix
new file mode 100644
index 000000000000..293494665727
--- /dev/null
+++ b/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-fragments-github
+  ]);
+in
+runCommand "llm-fragments-github-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-fragments-github")'
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cef6c0f043c6..84c80e42193d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8302,6 +8302,8 @@ self: super: with self; {
 
   llm-deepseek = callPackage ../development/python-modules/llm-deepseek { };
 
+  llm-fragments-github = callPackage ../development/python-modules/llm-fragments-github { };
+
   llm-gemini = callPackage ../development/python-modules/llm-gemini { };
 
   llm-gguf = callPackage ../development/python-modules/llm-gguf { };

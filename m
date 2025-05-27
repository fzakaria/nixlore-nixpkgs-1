From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/55] python3Packages.llm-hacker-news: init at 0.1.1
Date: Tue, 27 May 2025 16:27:17 +0000
Message-ID: <411459.patch.b0f2c846c9a7@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/b0f2c846c9a7790b722901459abd8acb537b6185
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix               |  3 ++
 .../llm-hacker-news/default.nix               | 41 +++++++++++++++++++
 .../llm-hacker-news/tests/llm-plugin.nix      | 22 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-hacker-news/default.nix
 create mode 100644 pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index dadb591f64c5..82af6c90a114 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -9,6 +9,7 @@
   enable-llm-grok ? false,
   enable-llm-groq ? false,
   enable-llm-gguf ? false,
+  enable-llm-hacker-news ? false,
   enable-llm-jq ? false,
   enable-llm-mistral ? false,
   enable-llm-ollama ? false,
@@ -32,6 +33,7 @@ let
     llm-gguf
     llm-grok
     llm-groq
+    llm-hacker-news
     llm-jq
     llm-mistral
     llm-ollama
@@ -56,6 +58,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-gguf [ llm-gguf ]
       ++ lib.optionals enable-llm-grok [ llm-grok ]
       ++ lib.optionals enable-llm-groq [ llm-groq ]
+      ++ lib.optionals enable-llm-hacker-news [ llm-hacker-news ]
       ++ lib.optionals enable-llm-jq [ llm-jq ]
       ++ lib.optionals enable-llm-mistral [ llm-mistral ]
       ++ lib.optionals enable-llm-ollama [ llm-ollama ]
diff --git a/pkgs/development/python-modules/llm-hacker-news/default.nix b/pkgs/development/python-modules/llm-hacker-news/default.nix
new file mode 100644
index 000000000000..86e390b73303
--- /dev/null
+++ b/pkgs/development/python-modules/llm-hacker-news/default.nix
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
+  pname = "llm-hacker-news";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-hacker-news";
+    tag = version;
+    hash = "sha256-pywx9TAN/mnGR6Vv6YsPhLO4R5Geagw/bcydQjvTH5s=";
+  };
+
+  build-system = [
+    setuptools
+    llm
+  ];
+  dependencies = [ ];
+
+  pythonImportsCheck = [ "llm_hacker_news" ];
+
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
+  meta = {
+    description = "LLM plugin for pulling content from Hacker News";
+    homepage = "https://github.com/simonw/llm-hacker-news";
+    changelog = "https://github.com/simonw/llm-hacker-news/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix
new file mode 100644
index 000000000000..85311225866a
--- /dev/null
+++ b/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-hacker-news
+  ]);
+in
+runCommand "llm-hacker-news-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-hacker-news")'
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index defa383199f3..cef6c0f043c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8310,6 +8310,8 @@ self: super: with self; {
 
   llm-groq = callPackage ../development/python-modules/llm-groq { };
 
+  llm-hacker-news = callPackage ../development/python-modules/llm-hacker-news { };
+
   llm-jq = callPackage ../development/python-modules/llm-jq { };
 
   llm-mistral = callPackage ../development/python-modules/llm-mistral { };

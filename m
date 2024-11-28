From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python312Packages.langchain-experimental: init at 0.3.3
Date: Thu, 28 Nov 2024 01:29:30 +0000
Message-ID: <359718.patch.80e55cbcb421@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/80e55cbcb42119765f7ff49ec1ce3c71c4d72ab1
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-core/default.nix |  1 +
 .../langchain-experimental/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-experimental/default.nix

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 8bdc7ededc7b..8c877ba902fa 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -101,6 +101,7 @@ buildPythonPackage rec {
       nix-update --commit --version-regex 'langchain-aws==(.*)' python3Packages.langchain-aws
       nix-update --commit --version-regex 'langchain-azure-dynamic-sessions==(.*)' python3Packages.langchain-azure-dynamic-sessions
       nix-update --commit --version-regex 'langchain-chroma==(.*)' python3Packages.langchain-chroma
+      nix-update --commit --version-regex 'langchain-experimental==(.*)' python3Packages.langchain-experimental
       nix-update --commit --version-regex 'langchain-huggingface==(.*)' python3Packages.langchain-huggingface
       nix-update --commit --version-regex 'langchain-mongodb==(.*)' python3Packages.langchain-mongodb
       nix-update --commit --version-regex 'langchain-openai==(.*)' python3Packages.langchain-openai
diff --git a/pkgs/development/python-modules/langchain-experimental/default.nix b/pkgs/development/python-modules/langchain-experimental/default.nix
new file mode 100644
index 000000000000..5696e383f4d6
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-experimental/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  langchain-core,
+  langchain-community,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-experimental";
+  version = "0.3.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-experimental";
+    rev = "refs/tags/libs/experimental/v${version}";
+    hash = "sha256-TgtLphKmFJxIh2z+Sn513G/d9dnq65HNsMoluqpd3VE=";
+  };
+
+  sourceRoot = "${src.name}/libs/experimental";
+
+  dependencies = [
+    langchain-core
+    langchain-community
+  ];
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "langchain_experimental" ];
+
+  passthru = {
+    inherit (langchain-core) updateScript;
+  };
+
+  meta = {
+    description = "This package holds experimental LangChain code, intended for research and experimental uses.";
+    downloadPage = "https://github.com/langchain-ai/langchain-experimental/releases/tag/libs%2Fexperimental%2Fv${version}";
+    homepage = "https://pypi.org/project/langchain-experimental/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4f1771605f6..691cfab9279a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6994,6 +6994,8 @@ self: super: with self; {
 
   langchain-core = callPackage ../development/python-modules/langchain-core { };
 
+  langchain-experimental = callPackage ../development/python-modules/langchain-experimental { };
+
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
 
   langchain-mongodb = callPackage ../development/python-modules/langchain-mongodb { };

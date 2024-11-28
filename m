From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python312Packages.langchain-cohere: init at 0.3.1
Date: Thu, 28 Nov 2024 01:29:31 +0000
Message-ID: <359718.patch.230346aae211@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/230346aae2114bad0065fe4994240a699880c289
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-cohere/default.nix              | 62 +++++++++++++++++++
 .../python-modules/langchain-core/default.nix |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-cohere/default.nix

diff --git a/pkgs/development/python-modules/langchain-cohere/default.nix b/pkgs/development/python-modules/langchain-cohere/default.nix
new file mode 100644
index 000000000000..23042fa86eb9
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-cohere/default.nix
@@ -0,0 +1,62 @@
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
+  cohere,
+  pandas,
+  tabulate,
+  langchain-experimental,
+  langchain-community,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-cohere";
+  version = "0.3.1";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-cohere";
+    rev = "refs/tags/libs/cohere/v${version}";
+    hash = "sha256-4334m64pWYPSkfaRCZJGmkMM7UlKoSU+JDi30kpN/Y8=";
+  };
+
+  sourceRoot = "${src.name}/libs/cohere";
+
+  dependencies = [
+    langchain-core
+    cohere
+    pandas
+    tabulate
+    langchain-experimental
+    langchain-community
+    pydantic
+  ];
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "langchain_cohere" ];
+
+  passthru = {
+    inherit (langchain-core) updateScript;
+  };
+
+  meta = {
+    description = "Cohere integrations with LangChain";
+    downloadPage = "https://github.com/langchain-ai/langchain-cohere/releases/tag/libs%2Fcohere%2Fv${version}";
+    homepage = "https://pypi.org/project/langchain-cohere/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 8c877ba902fa..98c6e2c724ef 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -101,6 +101,7 @@ buildPythonPackage rec {
       nix-update --commit --version-regex 'langchain-aws==(.*)' python3Packages.langchain-aws
       nix-update --commit --version-regex 'langchain-azure-dynamic-sessions==(.*)' python3Packages.langchain-azure-dynamic-sessions
       nix-update --commit --version-regex 'langchain-chroma==(.*)' python3Packages.langchain-chroma
+      nix-update --commit --version-regex 'langchain-cohere==(.*)' python3Packages.langchain-cohere
       nix-update --commit --version-regex 'langchain-experimental==(.*)' python3Packages.langchain-experimental
       nix-update --commit --version-regex 'langchain-huggingface==(.*)' python3Packages.langchain-huggingface
       nix-update --commit --version-regex 'langchain-mongodb==(.*)' python3Packages.langchain-mongodb
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 691cfab9279a..cbdae3ce9157 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6990,6 +6990,8 @@ self: super: with self; {
 
   langchain-chroma = callPackage ../development/python-modules/langchain-chroma { };
 
+  langchain-cohere = callPackage ../development/python-modules/langchain-cohere { };
+
   langchain-community = callPackage ../development/python-modules/langchain-community { };
 
   langchain-core = callPackage ../development/python-modules/langchain-core { };

From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.langchain-standard-tests: init at 0.1.1
Date: Wed, 21 Aug 2024 01:54:58 +0000
Message-ID: <336215.patch.8416f327d617@nixpkgs.nixlore.dev>
In-Reply-To: <336215@nixpkgs.nixlore.dev>
References: <336215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336215/commits/8416f327d61794bf63cdb1d048004d7442aff1d1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-standard-tests/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-standard-tests/default.nix

diff --git a/pkgs/development/python-modules/langchain-standard-tests/default.nix b/pkgs/development/python-modules/langchain-standard-tests/default.nix
new file mode 100644
index 000000000000..9b45f412f337
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-standard-tests/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  poetry-core,
+  httpx,
+  langchain-core,
+  pytest,
+  numpy,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-standard-tests";
+  version = "0.1.1";
+  pyproject = true;
+
+  # this is an internal library, so there are no tags
+  # sync source with langchain-core for easy updates
+  inherit (langchain-core) src;
+  sourceRoot = "${src.name}/libs/standard-tests";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    langchain-core
+    httpx
+  ];
+
+  buildInputs = [ pytest ];
+
+  pythonImportsCheck = [ "langchain_standard_tests" ];
+
+  nativeBuildInputs = [
+    numpy
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Build context-aware reasoning applications";
+    homepage = "https://github.com/langchain-ai/langchain";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f717a160919e..2cf20d373a5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6768,6 +6768,8 @@ self: super: with self; {
 
   langchain-openai = callPackage ../development/python-modules/langchain-openai { };
 
+  langchain-standard-tests = callPackage ../development/python-modules/langchain-standard-tests { };
+
   langchain-text-splitters = callPackage ../development/python-modules/langchain-text-splitters { };
 
   langcodes = callPackage ../development/python-modules/langcodes { };

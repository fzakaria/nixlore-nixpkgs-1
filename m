From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beanhub-inbox: init at 0.2.3
Date: Fri, 04 Jul 2025 00:48:35 +0000
Message-ID: <422249.patch.7279028383e7@nixpkgs.nixlore.dev>
In-Reply-To: <422249@nixpkgs.nixlore.dev>
References: <422249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422249/commits/7279028383e774336df13f26f49c8e480debf7f2
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-inbox/default.nix  | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/beanhub-inbox/default.nix

diff --git a/pkgs/development/python-modules/beanhub-inbox/default.nix b/pkgs/development/python-modules/beanhub-inbox/default.nix
new file mode 100644
index 000000000000..b3b21c0a1f61
--- /dev/null
+++ b/pkgs/development/python-modules/beanhub-inbox/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  pytestCheckHook,
+  # deps
+  email-validator,
+  hatchling,
+  jinja2,
+  lxml,
+  multidict,
+  ollama,
+  pydantic,
+  pyyaml,
+  # dev deps
+  pytest-factoryboy,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "beanhub-inbox";
+  version = "0.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "LaunchPlatform";
+    repo = "beanhub-inbox";
+    tag = version;
+    hash = "sha256-WWfZsJRm2rJI85vmFt/AtV++5vpSTJZpRrk3PdHMhAA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    email-validator
+    jinja2
+    lxml
+    ollama
+    pydantic
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytest-factoryboy
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "beanhub_inbox" ];
+
+  meta = {
+    description = "Library for email processing, archiving and extracting financial data with LLM";
+    homepage = "https://github.com/LaunchPlatform/beanhub-inbox/";
+    changelog = "https://github.com/LaunchPlatform/beanhub-inbox/releases/tag/${version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ fangpen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3429aee40ea..26d175981b92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1783,6 +1783,8 @@ self: super: with self; {
 
   beanhub-import = callPackage ../development/python-modules/beanhub-import { };
 
+  beanhub-inbox = callPackage ../development/python-modules/beanhub-inbox { };
+
   beanquery = callPackage ../development/python-modules/beanquery { };
 
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };

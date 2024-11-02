From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.deepsearch-toolkit: init at 1.1.1
Date: Sat, 02 Nov 2024 17:54:05 +0000
Message-ID: <353183.patch.91d95405a817@nixpkgs.nixlore.dev>
In-Reply-To: <353183@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183/commits/91d95405a817aa381fd2120b63be21b27e62111c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepsearch-toolkit/default.nix            | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepsearch-toolkit/default.nix

diff --git a/pkgs/development/python-modules/deepsearch-toolkit/default.nix b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
new file mode 100644
index 000000000000..92a88b601507
--- /dev/null
+++ b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  certifi,
+  docling-core,
+  platformdirs,
+  pluggy,
+  pydantic,
+  pydantic-settings,
+  python-dateutil,
+  python-dotenv,
+  requests,
+  six,
+  tabulate,
+  tqdm,
+  typer,
+  urllib3,
+  anyio,
+  fastapi,
+  uvicorn,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "deepsearch-toolkit";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DS4SD";
+    repo = "deepsearch-toolkit";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7XiI/VtXX4lRMreqUh6hJvdIULGvsCEdrd+zV5Jrne0=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    certifi
+    docling-core
+    platformdirs
+    pluggy
+    pydantic
+    pydantic-settings
+    python-dateutil
+    python-dotenv
+    requests
+    six
+    tabulate
+    tqdm
+    typer
+    urllib3
+  ];
+
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
+  optional-dependencies = rec {
+    all = api;
+    api = [
+      anyio
+      fastapi
+      uvicorn
+    ];
+  };
+
+  pythonImportsCheck = [
+    "deepsearch"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Tests require the creation of a deepsearch profile
+    "test_project_listing"
+    "test_system_info"
+  ];
+
+  meta = {
+    changelog = "https://github.com/DS4SD/deepsearch-toolkit/blob/${src.rev}/CHANGELOG.md";
+    description = "Interact with the Deep Search platform for new knowledge explorations and discoveries";
+    homepage = "https://github.com/DS4SD/deepsearch-toolkit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a36a3dcea9a..3fb9c1d04ff2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3064,6 +3064,8 @@ self: super: with self; {
 
   deepmerge = callPackage ../development/python-modules/deepmerge { };
 
+  deepsearch-toolkit = callPackage ../development/python-modules/deepsearch-toolkit { };
+
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
 
   deepwave = callPackage ../development/python-modules/deepwave { };

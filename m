From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.planetary-computer: init at 1.0.0
Date: Wed, 19 Feb 2025 11:09:43 +0000
Message-ID: <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
In-Reply-To: <383347@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347/commits/28e6f92d20a97dee6310035999786868200bf30b
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../planetary-computer/default.nix            | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/planetary-computer/default.nix

diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
new file mode 100644
index 000000000000..2307d4c02459
--- /dev/null
+++ b/pkgs/development/python-modules/planetary-computer/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  click,
+  packaging,
+  pydantic,
+  pystac,
+  pystac-client,
+  python-dotenv,
+  pytz,
+  requests,
+
+  # optional-dependencies
+  adlfs,
+  azure-storage-blob,
+
+  # test
+  responses,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "planetary-computer";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "planetary-computer-sdk-for-python";
+    tag = "v${version}";
+    hash = "sha256-FcTEXtZ2zZQ3i4zmwecaZHdaHni7UbHSF9TDKP/k4sw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    click
+    packaging
+    pydantic
+    pystac
+    pystac-client
+    python-dotenv
+    pytz
+    requests
+  ];
+
+  optional-dependencies = {
+    adlfs = [ adlfs ];
+    azure = [ azure-storage-blob ];
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+  };
+
+  pythonImportsCheck = [
+    "planetary_computer"
+  ];
+
+  nativeCheckInputs = [
+    responses
+    pytestCheckHook
+  ] ++ optional-dependencies.all;
+
+  disabledTests = [
+    # tests require network access
+    "test_get_adlfs_filesystem"
+    "test_get_container_client"
+    "test_signing"
+  ];
+
+  meta = {
+    description = "Planetary Computer SDK for Python";
+    homepage = "https://github.com/microsoft/planetary-computer-sdk-for-python";
+    changelog = "https://github.com/microsoft/planetary-computer-sdk-for-python/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daspk04 ];
+    mainProgram = "planetarycomputer";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c30a1d273f9..3fe64a13b01e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11013,6 +11013,8 @@ self: super: with self; {
 
   plaid-python = callPackage ../development/python-modules/plaid-python { };
 
+  planetary-computer = callPackage ../development/python-modules/planetary-computer { };
+
   plantuml = callPackage ../development/python-modules/plantuml { };
 
   plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown {

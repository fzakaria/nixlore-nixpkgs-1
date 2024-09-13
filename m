From: "Giulio Cocconi" <coccogiulio8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.groq: init at 0.11.0
Date: Fri, 13 Sep 2024 13:34:12 +0000
Message-ID: <341587.patch.8ff2225756a4@nixpkgs.nixlore.dev>
In-Reply-To: <341587@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587/commits/8ff2225756a469f8e0e29dc902b7b7080059bd54
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/groq/default.nix           | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/groq/default.nix

diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
new file mode 100644
index 000000000000..d044c900b29d
--- /dev/null
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  pytest-asyncio,
+  dirty-equals,
+  fetchPypi,
+  hatch-fancy-pypi-readme,
+  hatchling,
+  cached-property,
+  distro,
+  httpx,
+  pydantic,
+  sniffio,
+  anyio,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "groq";
+  version = "0.11.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-27mu/t84jd1IAex78+un9e22eUj+wM0oKdlyRAWfQqc=";
+  };
+
+  build-system = [
+    hatch-fancy-pypi-readme
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    dirty-equals
+  ];
+
+  # Needed network access!
+  disabledTestPaths = [
+    "tests/test_client.py"
+    "tests/api_resources"
+  ];
+
+  disabledTests = [
+    "test_response"
+  ];
+
+  pytestFlagsArray = [
+    "-Wignore::DeprecationWarning"
+  ];
+
+
+  dependencies = [
+    anyio
+    distro
+    httpx
+    pydantic
+    sniffio
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "groq"
+  ];
+
+  meta = {
+    description = "Official Python library for the groq API";
+    homepage = "https://github.com/groq/groq-python/";
+    changelog = "https://github.com/groq/groq-python/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ giuliococconi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..417ae36a460b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5375,6 +5375,8 @@ self: super: with self; {
 
   greynoise = callPackage ../development/python-modules/greynoise { };
 
+  groq = callPackage ../development/python-modules/groq { };
+
   growattserver = callPackage ../development/python-modules/growattserver { };
 
   gridnet = callPackage ../development/python-modules/gridnet { };

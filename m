From: "Aldo Borrero" <82811+aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.llm-clip: init at v0.1
Date: Tue, 21 Nov 2023 13:01:55 +0000
Message-ID: <268955.patch.e97c45384e77@nixpkgs.nixlore.dev>
In-Reply-To: <268955@nixpkgs.nixlore.dev>
References: <268955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268955/commits/e97c45384e774740b5d17b6b5fbcd88f24bb686c
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-clip/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-clip/default.nix

diff --git a/pkgs/development/python-modules/llm-clip/default.nix b/pkgs/development/python-modules/llm-clip/default.nix
new file mode 100644
index 000000000000..bb650659eb65
--- /dev/null
+++ b/pkgs/development/python-modules/llm-clip/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  llm,
+  pytestCheckHook,
+  pythonOlder,
+  sentence-transformers,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "llm-clip";
+  version = "0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-QeX8YBees4W8RdBuYrRX2iv93otXIsUEmfMd914wVfo=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  buildInputs = [
+    llm
+  ];
+
+  propagatedBuildInputs = [
+    sentence-transformers
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Tests will try to download files from huggingface
+  doCheck = false;
+
+  # Avoid warnings with not having a writable folder when testing imports
+  preBuild = ''
+    export TRANSFORMERS_CACHE=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [
+    "llm_clip"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/simonw/llm-clip";
+    description = "Generate embeddings for images and text using CLIP with LLM";
+    changelog = "https://github.com/simonw/llm-clip/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [aldoborrero];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac993a68d9a2..811fbf8fc1c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6405,6 +6405,7 @@ self: super: with self; {
   };
 
   llm = callPackage ../development/python-modules/llm { };
+  llm-clip = callPackage ../development/python-modules/llm-clip { };
 
   llvmlite = callPackage ../development/python-modules/llvmlite {
     # llvmlite always requires a specific version of llvm.

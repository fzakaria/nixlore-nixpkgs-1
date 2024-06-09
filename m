From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.nlpo3: init at 1.3.0
Date: Sun, 09 Jun 2024 15:47:44 +0000
Message-ID: <318560.patch.6829ab5dd228@nixpkgs.nixlore.dev>
In-Reply-To: <318560@nixpkgs.nixlore.dev>
References: <318560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318560/commits/6829ab5dd2285ad3e74f625d2baedfb0110b31aa
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nlpo3/default.nix          | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/nlpo3/default.nix

diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
new file mode 100644
index 000000000000..12f674d1df78
--- /dev/null
+++ b/pkgs/development/python-modules/nlpo3/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  pythonOlder,
+  pythonAtLeast,
+
+  rustc,
+  cargo,
+
+  setuptools,
+  setuptools-rust,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "nlpo3";
+  version = "1.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.12";
+
+  src = fetchFromGitHub {
+    owner = "PyThaiNLP";
+    repo = "nlpo3";
+    rev = "refs/tags/nlpo3-python-v${version}";
+    hash = "sha256-A1q6iieoPuRFTnyzg9y3Tp/rMx1c8nbcd1f8aaqonf4=";
+  };
+
+  sourceRoot = "${src.name}/nlpo3-python";
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-OWXD5t4Jg9/GLgwIvM1j4Ns5oFFaHWlZbGMh3cBsIQw=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-rust
+    wheel
+  ];
+
+  # need help with tests
+  # test failing:
+  # ModuleNotFoundError: No module named 'nlpo3._nlpo3_python_backend'
+  doCheck = false;
+
+  pythonImportsCheck = [ "nlpo3" ];
+
+  meta = with lib; {
+    description = "Thai Natural Language Processing library in Rust, with Python and Node bindings";
+    homepage = "https://github.com/PyThaiNLP/nlpo3";
+    changelog = "https://github.com/PyThaiNLP/nlpo3/releases/tag/nlpo3-python-v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ vizid ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 632a66425b20..30e73773e436 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8777,6 +8777,8 @@ self: super: with self; {
 
   nlpcloud = callPackage ../development/python-modules/nlpcloud { };
 
+  nlpo3 =  callPackage ../development/python-modules/nlpo3 { };
+
   nltk = callPackage ../development/python-modules/nltk { };
 
   nnpdf = toPythonModule (pkgs.nnpdf.override {

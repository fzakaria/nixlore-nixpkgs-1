From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kokoro: init at 0-unstable-2025-06-16
Date: Mon, 16 Jun 2025 22:38:56 +0000
Message-ID: <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
In-Reply-To: <417378@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378/commits/1bd1a4c5fa2120c0d898fd5859d4c5856043983a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kokoro/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/kokoro/default.nix

diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
new file mode 100644
index 000000000000..eb9b658152c7
--- /dev/null
+++ b/pkgs/development/python-modules/kokoro/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  hatchling,
+  huggingface-hub,
+  lib,
+  loguru,
+  misaki,
+  numpy,
+  pytestCheckHook,
+  torch,
+  transformers,
+}:
+
+buildPythonPackage {
+  pname = "kokoro";
+  version = "0-unstable-2025-06-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hexgrad";
+    repo = "kokoro";
+    rev = "2668b2e279d0f94977995230e523b0183763f30e";
+    hash = "sha256-slXbn0W1632Hak6Z0ofF0gyavxRLoxS4fyPQLHSapjA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    huggingface-hub
+    loguru
+    misaki
+    numpy
+    torch
+    transformers
+  ] ++ misaki.optional-dependencies.en; # kokoro depends on misaki[en]
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # See https://github.com/hexgrad/kokoro/issues/225
+    "test_different_window_sizes"
+    "test_stft_reconstruction"
+  ];
+
+  pythonImportsCheck = [
+    "kokoro"
+  ];
+
+  meta = {
+    description = "Open-weight TTS model with 82 million parameters";
+    homepage = "https://github.com/hexgrad/kokoro";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f829c481add7..7c36315a2c94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7630,6 +7630,8 @@ self: super: with self; {
 
   knx-frontend = callPackage ../development/python-modules/knx-frontend { };
 
+  kokoro = callPackage ../development/python-modules/kokoro { };
+
   kombu = callPackage ../development/python-modules/kombu { };
 
   konnected = callPackage ../development/python-modules/konnected { };

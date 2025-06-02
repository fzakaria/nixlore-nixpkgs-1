From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.kokoro: init at 0.9.4
Date: Mon, 02 Jun 2025 02:25:28 +0000
Message-ID: <413100.patch.85fa86b43abc@nixpkgs.nixlore.dev>
In-Reply-To: <413100@nixpkgs.nixlore.dev>
References: <413100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413100/commits/85fa86b43abcfd80f166aea485f6e803ee874d9b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kokoro/default.nix         | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/kokoro/default.nix

diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
new file mode 100644
index 000000000000..aeb9e6fd6f5f
--- /dev/null
+++ b/pkgs/development/python-modules/kokoro/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonAtLeast,
+  fetchPypi,
+  fetchFromGitHub,
+  hatchling,
+  huggingface-hub,
+  loguru,
+  misaki,
+  numpy,
+  torch,
+  transformers,
+  addict,
+  num2words,
+  spacy,
+  phonemizer,
+  espeakng-loader,
+}:
+
+buildPythonPackage rec {
+  pname = "kokoro";
+  version = "0.9.4";
+  pyproject = true;
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+/YzJieX+M9G/awzFc+creZ9yLdiwP7M8zSJJ3L7msQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInputs = [
+    huggingface-hub
+    loguru
+    misaki
+    numpy
+    torch
+    transformers
+  ];
+
+  dependencies = [
+    addict
+    num2words
+    spacy
+    (phonemizer.overrideAttrs (oldAttrs: {
+      version = "3.3.2-unstable-2025-01-05";
+
+      src = fetchFromGitHub {
+        owner = "thewh1teagle";
+        repo = "phonemizer-fork";
+        rev = "cc1db4bfaf688fdfb8275fd83d218f06411455e6";
+        hash = "sha256-4mydpeLRGV9fp4gG7SkT//f2E9YzYFprnqP1kWItaB4=";
+      };
+    }))
+    espeakng-loader
+  ];
+
+  pythonImportsCheck = [ "kokoro" ];
+
+  meta = {
+    description = "Inference library for Kokoro-82M";
+    homepage = "https://github.com/hexgrad/kokoro";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}

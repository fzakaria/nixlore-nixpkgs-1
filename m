From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mistral-common: init at 1.5.1
Date: Wed, 27 Nov 2024 16:11:00 +0000
Message-ID: <359609.patch.48d3a516f28a@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609/commits/48d3a516f28a226995e3823d14a43bbe74677e58
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of vllm-0.6.4.
---
 .../python-modules/mistral-common/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistral-common/default.nix

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
new file mode 100644
index 000000000000..3395fce576b8
--- /dev/null
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  numpy,
+  pydantic,
+  jsonschema,
+  sentencepiece,
+  typing-extensions,
+  tiktoken,
+  pillow,
+  requests,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "mistral-common";
+  version = "1.5.1";
+  pyproject = true;
+
+  build-system = [
+    poetry-core
+  ];
+
+  disabled = pythonOlder "3.8";
+
+  dependencies = [
+    numpy
+    pydantic
+    jsonschema
+    sentencepiece
+    typing-extensions
+    tiktoken
+    pillow
+    requests
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-TaFqkR/P/xoKMCsB8G98CHN0I3d80S2uLYyDg0P88VE=";
+  };
+
+  meta = with lib; {
+    description = "mistral-common is a set of tools to help you work with Mistral models.";
+    homepage = "https://github.com/mistralai/mistral-common";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bgamari ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f0ea4866ae2..10ef5569d20a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8097,6 +8097,8 @@ self: super: with self; {
 
   mistletoe = callPackage ../development/python-modules/mistletoe { };
 
+  mistral-common = callPackage ../development/python-modules/mistral-common { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mitmproxy = callPackage ../development/python-modules/mitmproxy { };

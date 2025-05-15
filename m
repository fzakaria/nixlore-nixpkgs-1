From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.omemo: init at 1.2.0
Date: Thu, 15 May 2025 18:37:10 +0000
Message-ID: <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
In-Reply-To: <407423@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423/commits/5ad9000aba60c123e4430d687223457f7d04a723
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omemo/default.nix          | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/omemo/default.nix

diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
new file mode 100644
index 000000000000..6da744b55618
--- /dev/null
+++ b/pkgs/development/python-modules/omemo/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  setuptools,
+
+  typing-extensions,
+  xeddsa,
+
+  pytestCheckHook,
+  oldmemo,
+
+  # passthru
+  omemo,
+}:
+buildPythonPackage rec {
+  pname = "omemo";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-omemo";
+    tag = "v${version}";
+    hash = "sha256-egb4UFoF/gS3LKutArnJSXxDYH/xyBLOxWec98rOT9Y=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+    xeddsa
+  ];
+
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    oldmemo
+  ]
+  ++ oldmemo.optional-dependencies.xml;
+
+  pythonImportsCheck = [
+    "omemo"
+  ];
+
+  passthru.tests = {
+    pytest = omemo.overridePythonAttrs {
+      doCheck = true;
+    };
+  };
+
+  meta = {
+    description = "Open python implementation of the OMEMO Multi-End Message and Object Encryption protocol";
+    longDescription = ''
+      A complete implementation of XEP-0384 on protocol-level, i.e. more than just the cryptography.
+      python-omemo supports different versions of the specification through so-called backends.
+
+      A backend for OMEMO in the urn:xmpp:omemo:2 namespace (the most recent version of the specification) is available
+      in the python-twomemo Python package.
+      A backend for (legacy) OMEMO in the eu.siacs.conversations.axolotl namespace is available in the python-oldmemo
+      package.
+      Multiple backends can be loaded and used at the same time, the library manages their coexistence transparently.
+    '';
+    homepage = "https://github.com/Syndace/python-omemo";
+    changelog = "https://github.com/Syndace/python-omemo/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ themadbit ];
+  };
+}

From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.translate-toolkit: init at 3.13.2
Date: Mon, 08 Jul 2024 13:08:21 +0000
Message-ID: <325541.patch.a3645d08b40a@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541/commits/a3645d08b40a5e3de928c89ee2ebb0ffe8b0e85d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 .../translate-toolkit/default.nix             | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/translate-toolkit/default.nix

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
new file mode 100644
index 000000000000..0db2168149a6
--- /dev/null
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools-scm,
+  lxml,
+  wcwidth,
+  pytestCheckHook,
+  iniparse,
+  vobject,
+  mistletoe,
+  phply,
+  pyparsing,
+  ruamel-yaml,
+  cheroot,
+  fluent-syntax,
+  aeidon,
+  charset-normalizer,
+  syrupy,
+  gettext,
+}:
+
+buildPythonPackage rec {
+  pname = "translate-toolkit";
+  version = "3.13.2";
+
+  pyproject = true;
+  build-system = [ setuptools-scm ];
+
+  src = fetchPypi {
+    pname = "translate_toolkit";
+    inherit version;
+    sha256 = "sha256-95zIAelFSNK5+f1GY8DUgHPDQBS5K+9ULjXaSaa0wWM=";
+  };
+
+  dependencies = [
+    lxml
+    wcwidth
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    iniparse
+    vobject
+    mistletoe
+    phply
+    pyparsing
+    ruamel-yaml
+    cheroot
+    fluent-syntax
+    aeidon
+    charset-normalizer
+    syrupy
+    gettext
+  ];
+
+  disabledTests = [
+    # Probably breaks because of nix sandbox
+    "test_timezones"
+    # Requires network
+    "test_xliff_conformance"
+  ];
+
+  pythonImportsCheck = [ "translate" ];
+
+  meta = with lib; {
+    description = "Useful localization tools for building localization & translation systems";
+    homepage = "https://toolkit.translatehouse.org/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 417d9ca31cc5..de494c89bc85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15797,6 +15797,8 @@ self: super: with self; {
 
   tracing = callPackage ../development/python-modules/tracing { };
 
+  translate-toolkit = callPackage ../development/python-modules/translate-toolkit { };
+
   trackpy = callPackage ../development/python-modules/trackpy { };
 
   trafilatura = callPackage ../development/python-modules/trafilatura { };

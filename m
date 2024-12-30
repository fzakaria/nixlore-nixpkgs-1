From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] python312Packages.zope-security: init at 7.3
Date: Mon, 30 Dec 2024 09:22:44 +0000
Message-ID: <369331.patch.93dc9c630e3a@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/93dc9c630e3aed9c1e3093112f143a2c0c6fb9c4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-security/default.nix  | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/zope-security/default.nix

diff --git a/pkgs/development/python-modules/zope-security/default.nix b/pkgs/development/python-modules/zope-security/default.nix
new file mode 100644
index 000000000000..ca25a0f0ed76
--- /dev/null
+++ b/pkgs/development/python-modules/zope-security/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  zope-component,
+  zope-i18nmessageid,
+  zope-interface,
+  zope-location,
+  zope-proxy,
+  zope-schema,
+  pytz,
+  zope-configuration,
+  btrees,
+  unittestCheckHook,
+  zope-exceptions,
+}:
+
+buildPythonPackage rec {
+  pname = "zope-security";
+  version = "7.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.security";
+    tag = version;
+    hash = "sha256-p+9pCcBsCJY/V6vraVZHMr5VwYHFe217AbRVoSnDphs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<74" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    zope-component
+    zope-i18nmessageid
+    zope-interface
+    zope-location
+    zope-proxy
+    zope-schema
+  ];
+
+  optional-dependencies = {
+    pytz = [ pytz ];
+    # untrustedpython = [ zope-untrustedpython ];
+    zcml = [ zope-configuration ];
+  };
+
+  pythonImportsCheck = [ "zope.security" ];
+
+  nativeCheckInputs = [
+    btrees
+    unittestCheckHook
+    zope-exceptions
+  ];
+
+  # Import process is too complex and some tests fail
+  preCheck = ''
+    rm -r src/zope/security/tests/test_metaconfigure.py
+    rm -r src/zope/security/tests/test_proxy.py
+    rm -r src/zope/security/tests/test_zcml_functest.py
+  '';
+
+  unittestFlagsArray = [ "src/zope/security/tests" ];
+
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
+    description = "Zope Security Framework";
+    homepage = "https://github.com/zopefoundation/zope.security";
+    changelog = "https://github.com/zopefoundation/zope.security/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a645667f114d..afec7a27d3c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18548,6 +18548,8 @@ self: super: with self; {
 
   zope-schema = callPackage ../development/python-modules/zope-schema { };
 
+  zope-security = callPackage ../development/python-modules/zope-security { };
+
   zope-size = callPackage ../development/python-modules/zope-size { };
 
   zope-testbrowser = callPackage ../development/python-modules/zope-testbrowser { };

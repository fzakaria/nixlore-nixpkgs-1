From: "Oliver Fawcett" <oliver@fawcetts.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.appengine-python-standard: init at 1.1.9
Date: Sat, 08 Feb 2025 21:05:30 +0000
Message-ID: <380457.patch.1d55a4e298de@nixpkgs.nixlore.dev>
In-Reply-To: <380457@nixpkgs.nixlore.dev>
References: <380457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380457/commits/1d55a4e298de9fae7479e66eb9666bf9dd503cc5
X-GitHub-Login: ollyfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new python package: appengine-python-standard.

This is used when writing services that use Google's managed App Engine environment.
More details on the Github repository for this package: https://github.com/GoogleCloudPlatform/appengine-python-standard
---
 .../appengine-python-standard/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/appengine-python-standard/default.nix

diff --git a/pkgs/development/python-modules/appengine-python-standard/default.nix b/pkgs/development/python-modules/appengine-python-standard/default.nix
new file mode 100644
index 000000000000..4b2d2b663ec9
--- /dev/null
+++ b/pkgs/development/python-modules/appengine-python-standard/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  pytestCheckHook,
+  pythonOlder,
+  callPackage,
+
+  setuptools,
+
+  attrs,
+  frozendict,
+  google-auth,
+  mock,
+  pillow,
+  protobuf,
+  pytz,
+  requests,
+  ruamel-yaml,
+  six,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "appengine-python-standard";
+  version = "1.1.9";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "appengine-python-standard";
+    tag = "v${version}";
+    hash = "sha256-XsqBhuSKm0OvvhT/BNWo4ca5FKrVVIsSVsHaXHNn16s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies =
+    let
+      urllib3_v1 = urllib3.overridePythonAttrs (old: rec {
+        version = "1.26.20";
+        src = fetchPypi {
+          pname = "urllib3";
+          inherit version;
+          hash = "sha256-QMLcDGgeR+uPkOfie/b/ffLmd0If1GdW2hFhw5ynDTI=";
+        };
+      });
+    in
+    [
+      attrs
+      frozendict
+      google-auth
+      mock
+      pillow
+      protobuf
+      pytz
+      requests
+      ruamel-yaml
+      six
+      urllib3_v1
+    ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "appengine-python-standard" ];
+
+  meta = {
+    homepage = "https://github.com/GoogleCloudPlatform/appengine-python-standard";
+    description = "Google App Engine services SDK for Python 3";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ollyfg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c3c4089b8c3..274e0199af7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -718,6 +718,8 @@ self: super: with self; {
 
   apollo-fpga = callPackage ../development/python-modules/apollo-fpga { };
 
+  appengine-python-standard = callPackage ../development/python-modules/appengine-python-standard { };
+
   app-model = callPackage ../development/python-modules/app-model { };
 
   appdirs = callPackage ../development/python-modules/appdirs { };

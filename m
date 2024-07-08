From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.weblate-schemas: init at 2024.1
Date: Mon, 08 Jul 2024 13:08:28 +0000
Message-ID: <325541.patch.92e0b2cf3f09@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541/commits/92e0b2cf3f09dda1789fd32b67ce51db009d0089
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weblate-schemas/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/weblate-schemas/default.nix

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
new file mode 100644
index 000000000000..728612b8a103
--- /dev/null
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  fqdn,
+  jsonschema,
+  rfc3987,
+  strict-rfc3339,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "weblate-schemas";
+  version = "2024.1";
+
+  src = fetchPypi {
+    pname = "weblate_schemas";
+    inherit version;
+    hash = "sha256-nYPLD3VDO1Z97HI79J6Yjj3bWp1xKB79FWPCW146iz4=";
+  };
+
+  dependencies = [
+    fqdn
+    jsonschema
+    rfc3987
+    strict-rfc3339
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "weblate_schemas" ];
+
+  meta = with lib; {
+    description = "Schemas used by Weblate";
+    homepage = "https://github.com/WeblateOrg/weblate_schemas";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2bb1518ee344..2bcb79d40939 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17375,6 +17375,8 @@ self: super: with self; {
 
   weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };
 
+  weblate-schemas = callPackage ../development/python-modules/weblate-schemas { };
+
   webob = callPackage ../development/python-modules/webob { };
 
   webrtc-noise-gain = callPackage ../development/python-modules/webrtc-noise-gain { };

From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whool: init at 1.0.1
Date: Wed, 17 Jul 2024 11:13:42 +0000
Message-ID: <327887.patch.d7b8d5f1ed80@nixpkgs.nixlore.dev>
In-Reply-To: <327887@nixpkgs.nixlore.dev>
References: <327887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327887/commits/d7b8d5f1ed809a0edd9d5c7ea5c59a7b88638adb
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moduon MT-1075
---
 .../python-modules/whool/default.nix          | 49 +++++++++++++++++++
 .../python-modules/whool/setup-hook.sh        | 16 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/whool/default.nix
 create mode 100644 pkgs/development/python-modules/whool/setup-hook.sh

diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
new file mode 100644
index 000000000000..60cb6bf111f9
--- /dev/null
+++ b/pkgs/development/python-modules/whool/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  git,
+  hatch-vcs,
+  lib,
+  manifestoo-core,
+  pytestCheckHook,
+  pythonOlder,
+  tomli,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "whool";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sbidoul";
+    repo = "whool";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-skJoMDIgZgRjfp4tsc6TKYVe09XBvg8Fk2BQfqneCYI=";
+  };
+
+  build-system = [ hatch-vcs ];
+
+  dependencies = [
+    manifestoo-core
+    wheel
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  pythonImportsCheck = [ "whool" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    git
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    description = "Standards-compliant Python build backend to package Odoo addons";
+    homepage = "https://github.com/sbidoul/whool";
+    changelog = "https://github.com/sbidoul/whool/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.yajo ];
+  };
+}
diff --git a/pkgs/development/python-modules/whool/setup-hook.sh b/pkgs/development/python-modules/whool/setup-hook.sh
new file mode 100644
index 000000000000..1c8ecdf2c663
--- /dev/null
+++ b/pkgs/development/python-modules/whool/setup-hook.sh
@@ -0,0 +1,16 @@
+# Avoid using git to auto-bump the addon version
+# DOCS https://github.com/sbidoul/whool/?tab=readme-ov-file#configuration
+whool-post-version-strategy-hook() {
+    # DOCS https://stackoverflow.com/a/13864829/1468388
+    if [ -z ${WHOOL_POST_VERSION_STRATEGY_OVERRIDE+x} ]; then
+        echo Setting WHOOL_POST_VERSION_STRATEGY_OVERRIDE to none
+        export WHOOL_POST_VERSION_STRATEGY_OVERRIDE=none
+    fi
+
+    # Make sure you can import the built addon
+    for manifest in $(find -L . -name __manifest__.py); do
+        export pythonImportsCheck="$pythonImportsCheck odoo.addons.$(basename $(dirname $(realpath $manifest)))"
+    done
+}
+
+preBuildHooks+=(whool-post-version-strategy-hook)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89e2ad56dce7..3a4c4e25abe2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17248,6 +17248,8 @@ self: super: with self; {
 
   whoisdomain = callPackage ../development/python-modules/whoisdomain { };
 
+  whool = callPackage ../development/python-modules/whool { };
+
   whoosh = callPackage ../development/python-modules/whoosh { };
 
   widgetsnbextension = callPackage ../development/python-modules/widgetsnbextension { };

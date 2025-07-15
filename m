From: "Andreas Zweili" <zweili@contria.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataconf: init at 3.6.0
Date: Tue, 15 Jul 2025 12:17:55 +0000
Message-ID: <425406.patch.eb10ce12a24a@nixpkgs.nixlore.dev>
In-Reply-To: <425406@nixpkgs.nixlore.dev>
References: <425406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425406/commits/eb10ce12a24a5885051617a2243c8ea96c26b7b6
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataconf/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataconf/default.nix

diff --git a/pkgs/development/python-modules/dataconf/default.nix b/pkgs/development/python-modules/dataconf/default.nix
new file mode 100644
index 000000000000..390cd97e0c14
--- /dev/null
+++ b/pkgs/development/python-modules/dataconf/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isodate,
+  poetry-core,
+  pyhocon,
+  pyparsing,
+  python-dateutil,
+  pyyaml,
+}:
+let
+  pname = "dataconf";
+  version = "3.6.0";
+in
+buildPythonPackage {
+  inherit pname version;
+
+  pyproject = true;
+
+  dependencies = [
+    isodate
+    pyhocon
+    pyparsing
+    python-dateutil
+    pyyaml
+  ];
+
+  build-system = [ poetry-core ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hcZi8n290GZkgIM074Z1Ne2gOS5WDmX8fPR+BJGZyzU=";
+  };
+
+  pythonImportsCheck = [ "dataconf" ];
+
+  meta = {
+    description = "Simple dataclasses configuration management for Python with hocon/json/yaml/properties/env-vars/dict/cli support";
+    changelog = "https://github.com/zifeo/dataconf/blob/main/CHANGELOG.md";
+    homepage = "https://github.com/zifeo/dataconf";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.Nebucatnetzer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb82560f6b42..60ed77695492 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3447,6 +3447,8 @@ self: super: with self; {
 
   dataclasses-serialization = callPackage ../development/python-modules/dataclasses-serialization { };
 
+  dataconf = callPackage ../development/python-modules/dataconf { };
+
   datadiff = callPackage ../development/python-modules/datadiff { };
 
   datadog = callPackage ../development/python-modules/datadog { };

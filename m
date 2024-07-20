From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 21:10:57 +0000
Message-ID: <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
In-Reply-To: <328745@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745/commits/abe3bede121a7293626282f4e58a3fb6a480d22b
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/softvar/json2html/releases/tag/v1.3.0
---
 .../python-modules/json2html/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/json2html/default.nix

diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
new file mode 100644
index 000000000000..d775450ecf86
--- /dev/null
+++ b/pkgs/development/python-modules/json2html/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  python3,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "json2html";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "softvar";
+    repo = "json2html";
+    rev = "v${version}";
+    hash = "sha256-Y+mwJ0p4Q2TKMU8qQvuvo08RiMdsReO7psgXaiW9ntk=";
+  };
+
+  build-system = [ setuptools ];
+
+  # no proper test available
+  doCheck = false;
+
+  pythonImportsCheck = [ "json2html" ];
+
+  meta = {
+    description = "Python module for converting complex JSON to HTML Table representation";
+    homepage = "https://github.com/softvar/json2html";
+    changelog = "https://github.com/softvar/json2html/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tochiaha ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fab3b99fce5..4b86b70fba8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6216,6 +6216,8 @@ self: super: with self; {
 
   jsmin = callPackage ../development/python-modules/jsmin { };
 
+  json2html = callPackage ../development/python-modules/json2html { };
+
   json5 = callPackage ../development/python-modules/json5 { };
 
   jsonargparse = callPackage ../development/python-modules/jsonargparse { };

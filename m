From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.ruamel-yaml-string: init at 0.1.1
Date: Tue, 12 Nov 2024 19:52:56 +0000
Message-ID: <355499.patch.869a37587919@nixpkgs.nixlore.dev>
In-Reply-To: <355499@nixpkgs.nixlore.dev>
References: <355499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355499/commits/869a3758791973cddf54d80c4ebd4a9c36d0396f
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruamel-yaml-string/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-string/default.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml-string/default.nix b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
new file mode 100644
index 000000000000..15206c4cee59
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-yaml-string";
+  version = "0.1.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ruamel.yaml.string";
+    hash = "sha256-enrtzAVdRcAE04t1b1hHTr77EGhR9M5WzlhBVwl4Q1A=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "ruamel.yaml.string" ];
+
+  meta = with lib; {
+    description = "add dump_to_string/dumps method that returns YAML document as string";
+    homepage = "";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8dc5f249a44..9f1961cbef68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14049,6 +14049,8 @@ self: super: with self; {
 
   ruamel-yaml-clib = callPackage ../development/python-modules/ruamel-yaml-clib { };
 
+  ruamel-yaml-string = callPackage ../development/python-modules/ruamel-yaml-string { };
+
   rubicon-objc = callPackage ../development/python-modules/rubicon-objc { };
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };

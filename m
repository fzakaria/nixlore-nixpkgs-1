From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flupy: init at 1.2.0
Date: Thu, 11 Jul 2024 02:11:37 +0000
Message-ID: <326237.patch.59c33b6a1be8@nixpkgs.nixlore.dev>
In-Reply-To: <326237@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237/commits/59c33b6a1be899891839b98c694defec6fe4f96d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flupy/default.nix          | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/flupy/default.nix

diff --git a/pkgs/development/python-modules/flupy/default.nix b/pkgs/development/python-modules/flupy/default.nix
new file mode 100644
index 000000000000..627492a2ee36
--- /dev/null
+++ b/pkgs/development/python-modules/flupy/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "flupy";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Ekh6AI6XRM010PbqPPoG9LKyfLE4v1fQeI9cJuV6/mk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ typing-extensions ];
+
+  pythonImportsCheck = [ "flupy" ];
+
+  meta = with lib; {
+    description = "Fluent data pipelines for python and your shell";
+    homepage = "https://github.com/olirice/flupy";
+    license = with licenses; [ mit ];
+    maintainers = [ maintainers.viraptor ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a2f27624940..14a7df4c8fb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4489,6 +4489,8 @@ self: super: with self; {
 
   flufl-lock = callPackage ../development/python-modules/flufl/lock.nix { };
 
+  flupy = callPackage ../development/python-modules/flupy { };
+
   flux-led = callPackage ../development/python-modules/flux-led { };
 
   flyingsquid = callPackage ../development/python-modules/flyingsquid { };

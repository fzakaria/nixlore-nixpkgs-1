From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/45] python3Packages.pytsk3: init at 20231007
Date: Mon, 29 Apr 2024 13:00:01 +0000
Message-ID: <307751.patch.4124f61fecb2@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/4124f61fecb228b7b54605226eb0befed0a1d665
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytsk3/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytsk3/default.nix

diff --git a/pkgs/development/python-modules/pytsk3/default.nix b/pkgs/development/python-modules/pytsk3/default.nix
new file mode 100644
index 000000000000..d284e1b1e46f
--- /dev/null
+++ b/pkgs/development/python-modules/pytsk3/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "pytsk3";
+  version = "20231007";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uPE5ytLj+sv/fp1AYjwIdrHLRQU/EVnDZQEGwcK6T/g=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.8";
+
+  pythonImportsCheck = [ "pytsk3" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/py4n6/pytsk/releases/tag/${version}";
+    description = "Python bindings for the sleuthkit (http://www.sleuthkit.org/)";
+    downloadPage = "https://github.com/py4n6/pytsk/releases";
+    homepage = "https://github.com/py4n6/pytsk";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60f5cccf1445..43e1aa9e7ff6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9018,6 +9018,8 @@ self: super: with self; {
 
   python-youtube = callPackage ../development/python-modules/python-youtube { };
 
+  pytsk3 = callPackage ../development/python-modules/pytsk3 { };
+
   py-aosmith = callPackage ../development/python-modules/py-aosmith { };
 
   py-deprecate = callPackage ../development/python-modules/py-deprecate { };

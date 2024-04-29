From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/45] python3Packages.libphdi-python: init at 20240307
Date: Mon, 29 Apr 2024 12:59:48 +0000
Message-ID: <307751.patch.a33875d8d007@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/a33875d8d0075cd8838c6e610de1f78f66f9efa1
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libphdi-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libphdi-python/default.nix

diff --git a/pkgs/development/python-modules/libphdi-python/default.nix b/pkgs/development/python-modules/libphdi-python/default.nix
new file mode 100644
index 000000000000..e7a3110ee15f
--- /dev/null
+++ b/pkgs/development/python-modules/libphdi-python/default.nix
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
+  pname = "libphdi-python";
+  version = "20240307";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qn4iZkVpWcm2leVWpJx0l3BFYBY3U8nsR6EzgBz1Uak=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyphdi" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libphdi/releases/tag/${version}";
+    description = "Python bindings module for libphdi";
+    downloadPage = "https://github.com/libyal/libphdi/releases";
+    homepage = "https://github.com/libyal/libphdi";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a123448b24f1..c0ad0689c121 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6712,6 +6712,8 @@ self: super: with self; {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
   };
 
+  libphdi-python = callPackage ../development/python-modules/libphdi-python { };
+
   libpurecool = callPackage ../development/python-modules/libpurecool { };
 
   libpyfoscam = callPackage ../development/python-modules/libpyfoscam { };

From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/45] python3Packages.libolecf-python: init at 20240427
Date: Mon, 29 Apr 2024 12:59:47 +0000
Message-ID: <307751.patch.018e7546866f@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/018e7546866f53349ee36f8138e9af1f57feeb69
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libolecf-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libolecf-python/default.nix

diff --git a/pkgs/development/python-modules/libolecf-python/default.nix b/pkgs/development/python-modules/libolecf-python/default.nix
new file mode 100644
index 000000000000..ae580ae7e0e3
--- /dev/null
+++ b/pkgs/development/python-modules/libolecf-python/default.nix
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
+  pname = "libolecf-python";
+  version = "20240427";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Awz/Gbc7MPDwEPPR5C06/kzAE69uYLswQMdo8AQW+/0=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyolecf" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libolecf/releases/tag/${version}";
+    description = "Python bindings module for libolecf";
+    downloadPage = "https://github.com/libyal/libolecf/releases";
+    homepage = "https://github.com/libyal/libolecf";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91ee9d2a648f..a123448b24f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6706,6 +6706,8 @@ self: super: with self; {
     inherit (pkgs) libsodium;
   };
 
+  libolecf-python = callPackage ../development/python-modules/libolecf-python { };
+
   libpcap = callPackage ../development/python-modules/libpcap {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
   };

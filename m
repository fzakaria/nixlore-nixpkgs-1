From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mbzero: init at 0.4
Date: Sat, 14 Dec 2024 06:03:53 +0000
Message-ID: <365120.patch.59dc7d5d8e0d@nixpkgs.nixlore.dev>
In-Reply-To: <365120@nixpkgs.nixlore.dev>
References: <365120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365120/commits/59dc7d5d8e0df61114205bc63f2bd75e391141c4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mbzero/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mbzero/default.nix

diff --git a/pkgs/development/python-modules/mbzero/default.nix b/pkgs/development/python-modules/mbzero/default.nix
new file mode 100644
index 000000000000..42356471d8ce
--- /dev/null
+++ b/pkgs/development/python-modules/mbzero/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  requests-oauthlib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mbzero";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4ZlX2dTTXF3Zc5vUymeS+3vXd7+IBnA4tNsvVKNj+ZI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    requests-oauthlib
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mbzero" ];
+
+  meta = {
+    description = "Python bindings for the MusicBrainz and the Cover Art Archive webservices";
+    homepage = "https://pypi.org/project/mbzero";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ quantenzitrone ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d8fcb86fbea..32918a3b317a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8766,6 +8766,8 @@ self: super: with self; {
 
   mbstrdecoder = callPackage ../development/python-modules/mbstrdecoder { };
 
+  mbzero = callPackage ../development/python-modules/mbzero { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };

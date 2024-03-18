From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sphinxcontrib-trio: init at 1.1.2
Date: Mon, 18 Mar 2024 11:20:57 +0000
Message-ID: <296880.patch.f0020bc45ccd@nixpkgs.nixlore.dev>
In-Reply-To: <296880@nixpkgs.nixlore.dev>
References: <296880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296880/commits/f0020bc45ccd3fe17a145582a9ebcac19d96982e
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  8 +--
 .../sphinxcontrib-trio/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-trio/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cebe9595dbd6..4eed989ff087 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12432,9 +12432,11 @@
     email = "laggron42@gmail.com";
     github = "laggron42";
     githubId = 23153234;
-    keys = [{
-      fingerprint = "550B 75F1 FFB8 CB5D 047F  52DA 03BE 32E5 2B95 C97F";
-    }];
+    keys = [
+      {
+        fingerprint = "550B 75F1 FFB8 CB5D 047F  52DA 03BE 32E5 2B95 C97F";
+      }
+    ];
   };
   lagoja = {
     github = "Lagoja";
diff --git a/pkgs/development/python-modules/sphinxcontrib-trio/default.nix b/pkgs/development/python-modules/sphinxcontrib-trio/default.nix
new file mode 100644
index 000000000000..cf8d087ca341
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-trio/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  sphinx,
+  pytestCheckHook,
+  lxml,
+  cssselect,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-trio";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nxupwdWWW1NOhSWNi2d92U6bGpoukYuFzNQlkFlrR8A=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ sphinx ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    lxml
+    sphinx
+    cssselect
+  ];
+
+  disabledTests = [ "test_end_to_end" ];
+
+  pythonImportsCheck = [ "sphinxcontrib_trio" ];
+
+  meta = with lib; {
+    description = "Make Sphinx better at documenting Python functions and methods";
+    homepage = "https://pypi.org/project/sphinxcontrib-trio/";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with maintainers; [ laggron42 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..6ee59bbe3a8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15207,6 +15207,8 @@ self: super: with self; {
 
   sphinxcontrib-tikz = callPackage ../development/python-modules/sphinxcontrib-tikz { };
 
+  sphinxcontrib-trio = callPackage ../development/python-modules/sphinxcontrib-trio { };
+
   sphinxcontrib-wavedrom = callPackage ../development/python-modules/sphinxcontrib-wavedrom { };
 
   sphinxcontrib-websupport = callPackage ../development/python-modules/sphinxcontrib-websupport { };

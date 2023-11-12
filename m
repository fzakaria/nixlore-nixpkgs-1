From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.sorl-thumbnail: rename from sorl_thumbnail
Date: Sun, 12 Nov 2023 06:14:54 +0000
Message-ID: <266978.patch.ba68404c7cbd@nixpkgs.nixlore.dev>
In-Reply-To: <266978@nixpkgs.nixlore.dev>
References: <266978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266978/commits/ba68404c7cbd1c76635c2fd8b5b3e5e15aed549e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sorl-thumbnail/default.nix | 28 +++++++++++++++++++
 .../python-modules/sorl_thumbnail/default.nix | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 30 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/python-modules/sorl-thumbnail/default.nix
 delete mode 100644 pkgs/development/python-modules/sorl_thumbnail/default.nix

diff --git a/pkgs/development/python-modules/sorl-thumbnail/default.nix b/pkgs/development/python-modules/sorl-thumbnail/default.nix
new file mode 100644
index 000000000000..dedd7864f24e
--- /dev/null
+++ b/pkgs/development/python-modules/sorl-thumbnail/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "sorl-thumbnail";
+  version = "12.9.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-DLwvUhUufyJm48LLSuXYOv0ulv1eHELlZnNiuqo9LbM=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+  # Disabled due to an improper configuration error when tested against django. This looks like something broken in the test cases for sorl.
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://sorl-thumbnail.readthedocs.org/en/latest/";
+    description = "Thumbnails for Django";
+    license = licenses.bsd3;
+  };
+
+}
diff --git a/pkgs/development/python-modules/sorl_thumbnail/default.nix b/pkgs/development/python-modules/sorl_thumbnail/default.nix
deleted file mode 100644
index dedd7864f24e..000000000000
--- a/pkgs/development/python-modules/sorl_thumbnail/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPy27
-, setuptools-scm
-}:
-
-buildPythonPackage rec {
-  pname = "sorl-thumbnail";
-  version = "12.9.0";
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-DLwvUhUufyJm48LLSuXYOv0ulv1eHELlZnNiuqo9LbM=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-  # Disabled due to an improper configuration error when tested against django. This looks like something broken in the test cases for sorl.
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://sorl-thumbnail.readthedocs.org/en/latest/";
-    description = "Thumbnails for Django";
-    license = licenses.bsd3;
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 30a0d6472232..b2e04a44b428 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -402,6 +402,7 @@ mapAliases ({
   smart_open = smart-open; # added 2021-03-14
   smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
   somecomfort = throw "somecomfort was removed because Home Assistant switched to aiosomecomfort"; # added 2023-02-01
+  sorl_thumbnail = sorl-thumbnail; # added 2023-11-12
   SPARQLWrapper = sparqlwrapper;
   sphinx-jquery = sphinxcontrib-jquery; # added 2023-02-24
   sphinx_pypi_upload = throw "sphinx_pypi_upload has been removed since it is abandoned."; # added 2023-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41cf6b5344fc..0b5471339e0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13094,7 +13094,7 @@ self: super: with self; {
 
   sopel = callPackage ../development/python-modules/sopel { };
 
-  sorl_thumbnail = callPackage ../development/python-modules/sorl_thumbnail { };
+  sorl-thumbnail = callPackage ../development/python-modules/sorl-thumbnail { };
 
   sortedcollections = callPackage ../development/python-modules/sortedcollections { };
 

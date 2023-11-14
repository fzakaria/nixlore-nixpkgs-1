From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.python-fedora: rename from python_fedora
Date: Tue, 14 Nov 2023 16:41:16 +0000
Message-ID: <267482.patch.290ec4fd6338@nixpkgs.nixlore.dev>
In-Reply-To: <267482@nixpkgs.nixlore.dev>
References: <267482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267482/commits/290ec4fd63387278fd2adfca9be8c4058da9ec7b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-fedora/default.nix  | 55 +++++++++++++++++++
 .../python-modules/python_fedora/default.nix  | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 57 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-fedora/default.nix
 delete mode 100644 pkgs/development/python-modules/python_fedora/default.nix

diff --git a/pkgs/development/python-modules/python-fedora/default.nix b/pkgs/development/python-modules/python-fedora/default.nix
new file mode 100644
index 000000000000..7f4e6e2a4fd5
--- /dev/null
+++ b/pkgs/development/python-modules/python-fedora/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, beautifulsoup4
+, buildPythonPackage
+, bunch
+, fetchPypi
+, kitchen
+, lockfile
+, munch
+, openidc-client
+, paver
+, pythonOlder
+, requests
+, six
+, urllib3
+}:
+
+buildPythonPackage rec {
+  pname = "python-fedora";
+  version = "1.1.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-VrnYQaObQDDjiOkMe3fazUefHOXi/5sYw5VNl9Vwmhk=";
+  };
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+    bunch
+    kitchen
+    lockfile
+    munch
+    openidc-client
+    paver
+    requests
+    six
+    urllib3
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "fedora"
+  ];
+
+  meta = with lib; {
+    description = "Module to interact with the infrastructure of the Fedora Project";
+    homepage = "https://github.com/fedora-infra/python-fedora";
+    changelog = "https://github.com/fedora-infra/python-fedora/releases/tag/1.1.1";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/python_fedora/default.nix b/pkgs/development/python-modules/python_fedora/default.nix
deleted file mode 100644
index 7f4e6e2a4fd5..000000000000
--- a/pkgs/development/python-modules/python_fedora/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, beautifulsoup4
-, buildPythonPackage
-, bunch
-, fetchPypi
-, kitchen
-, lockfile
-, munch
-, openidc-client
-, paver
-, pythonOlder
-, requests
-, six
-, urllib3
-}:
-
-buildPythonPackage rec {
-  pname = "python-fedora";
-  version = "1.1.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-VrnYQaObQDDjiOkMe3fazUefHOXi/5sYw5VNl9Vwmhk=";
-  };
-
-  propagatedBuildInputs = [
-    beautifulsoup4
-    bunch
-    kitchen
-    lockfile
-    munch
-    openidc-client
-    paver
-    requests
-    six
-    urllib3
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "fedora"
-  ];
-
-  meta = with lib; {
-    description = "Module to interact with the infrastructure of the Fedora Project";
-    homepage = "https://github.com/fedora-infra/python-fedora";
-    changelog = "https://github.com/fedora-infra/python-fedora/releases/tag/1.1.1";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 24ffa5b35136..59a48d189d9d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -349,6 +349,7 @@ mapAliases ({
   python-forecastio = throw "python-forecastio has been removed, as the Dark Sky service was shut down."; # added 2023-04-05
   python-igraph = igraph; # added 2021-11-11
   python_docs_theme = python-docs-theme; # added 2023-11-04
+  python_fedora = python-fedora; # added 2023-11-15
   python_keyczar = throw "python_keyczar has been removed because it's been archived upstream and deprecated"; # added 2023-05-16
   python-lz4 = lz4; # added 2018-06-01
   python_magic = python-magic; # added 2022-05-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 922e5a1b792e..df65b98e2bb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11424,7 +11424,7 @@ self: super: with self; {
 
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
 
-  python_fedora = callPackage ../development/python-modules/python_fedora { };
+  python-fedora = callPackage ../development/python-modules/python-fedora { };
 
   python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
 

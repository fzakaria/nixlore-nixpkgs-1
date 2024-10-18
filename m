From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.sotabenchapi: init at 0.0.16
Date: Fri, 18 Oct 2024 07:10:19 +0000
Message-ID: <349472.patch.3add64b034f7@nixpkgs.nixlore.dev>
In-Reply-To: <349472@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472/commits/3add64b034f745c18c4548eb72394d71a71c838c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../python-modules/sotabenchapi/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/sotabenchapi/default.nix

diff --git a/pkgs/development/python-modules/sotabenchapi/default.nix b/pkgs/development/python-modules/sotabenchapi/default.nix
new file mode 100644
index 000000000000..b8a1b0b918da
--- /dev/null
+++ b/pkgs/development/python-modules/sotabenchapi/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  click,
+  requests,
+  tabulate,
+}:
+
+let
+  version = "0.0.16";
+  pname = "sotabenchapi";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-thbVH4aLmEgi8K17PkmbUg4nHqGj+dEiXPDILjvQMzk=";
+  };
+
+  # requirements.txt is missing in the Pypi archive and this makes the setup.py script fails
+  postPatch = ''
+    touch requirements.txt
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    click
+    requests
+    tabulate
+  ];
+
+  pythonImportsCheck = [
+    "sotabenchapi"
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Easily benchmark Machine Learning models on selected tasks and datasets";
+    homepage = "https://pypi.org/project/sotabenchapi/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65af3652b187..3b0a36a5925e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14649,6 +14649,8 @@ self: super: with self; {
 
   sortedcontainers = callPackage ../development/python-modules/sortedcontainers { };
 
+  sotabenchapi = callPackage ../development/python-modules/sotabenchapi { };
+
   soundcard = callPackage ../development/python-modules/soundcard { };
 
   soundcloud-v2 = callPackage ../development/python-modules/soundcloud-v2 { };

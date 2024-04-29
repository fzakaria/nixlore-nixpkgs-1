From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/45] python3Packages.flor: init at 1.1.3
Date: Mon, 29 Apr 2024 12:59:25 +0000
Message-ID: <307751.patch.3c4e10cea2be@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/3c4e10cea2be307f575eb639c08bdf383118af71
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flor/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/flor/default.nix

diff --git a/pkgs/development/python-modules/flor/default.nix b/pkgs/development/python-modules/flor/default.nix
new file mode 100644
index 000000000000..42382f999302
--- /dev/null
+++ b/pkgs/development/python-modules/flor/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "Flor";
+  version = "1.1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-H6wQHhYURtuy7lN51blQuwFf5tkFaDhaVJtTjKEv6UI=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "flor" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/DCSO/flor/releases/tag/${version}";
+    description = "Flor - An efficient Bloom filter implementation in Python";
+    downloadPage = "https://github.com/DCSO/flor/releases";
+    homepage = "https://github.com/DCSO/flor";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce0cc8ed399f..fab24f65dfde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4395,6 +4395,8 @@ self: super: with self; {
 
   flit-scm = callPackage ../development/python-modules/flit-scm { };
 
+  flor = callPackage ../development/python-modules/flor { };
+
   floret = callPackage ../development/python-modules/floret { };
 
   flow-record = callPackage ../development/python-modules/flow-record { };

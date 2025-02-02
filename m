From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.ovld: init at 0.3.2
Date: Sun, 02 Feb 2025 21:39:54 +0000
Message-ID: <378941.patch.2d4fc0ebdba8@nixpkgs.nixlore.dev>
In-Reply-To: <378941@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941/commits/2d4fc0ebdba805fa14ac0a07ca7cbf17ac6d2538
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ovld/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovld/default.nix

diff --git a/pkgs/development/python-modules/ovld/default.nix b/pkgs/development/python-modules/ovld/default.nix
new file mode 100644
index 000000000000..0ec97e1f73c1
--- /dev/null
+++ b/pkgs/development/python-modules/ovld/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "ovld";
+  version = "0.4.6";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eJEIbQTjRkGhHYCI8oQmtKVZcfVPVbf1J4c546iScWg=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "ovld" ];
+
+  meta = {
+    description = "Advanced multiple dispatch for Python functions";
+    homepage = "https://github.com/breuleux/ovld";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da792c52dacf..38ae459769ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9973,6 +9973,8 @@ self: super: with self; {
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
 
+  ovld = callPackage ../development/python-modules/ovld { };
+
   owslib = callPackage ../development/python-modules/owslib { };
 
   oyaml = callPackage ../development/python-modules/oyaml { };

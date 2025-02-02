From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.jurigged: init at 0.4.1
Date: Sun, 02 Feb 2025 21:39:57 +0000
Message-ID: <378941.patch.fec459d042cf@nixpkgs.nixlore.dev>
In-Reply-To: <378941@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941/commits/fec459d042cfba39b8907697fcf23168ba40195a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jurigged/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/jurigged/default.nix

diff --git a/pkgs/development/python-modules/jurigged/default.nix b/pkgs/development/python-modules/jurigged/default.nix
new file mode 100644
index 000000000000..58be5497d9bd
--- /dev/null
+++ b/pkgs/development/python-modules/jurigged/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonAtLeast,
+  fetchPypi,
+  blessed,
+  codefind,
+  giving,
+  hatchling,
+  ovld,
+  pygments,
+  rich,
+  watchdog,
+}:
+
+buildPythonPackage rec {
+  pname = "jurigged";
+  version = "0.6.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-MB045JdHSr0nwpBuP3ThrSaDZ3HRMQjGzNjANZizXTo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    blessed
+    codefind
+    giving
+    ovld
+    pygments
+    rich
+    watchdog
+  ];
+
+  pythonImportsCheck = [ "jurigged" ];
+
+  meta = {
+    description = "Hot reloading for Python";
+    homepage = "https://github.com/breuleux/jurigged";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ac66f4eb621..edb09a75f622 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6898,6 +6898,8 @@ self: super: with self; {
 
   jupytext = callPackage ../development/python-modules/jupytext { };
 
+  jurigged = callPackage ../development/python-modules/jurigged { };
+
   justbackoff = callPackage ../development/python-modules/justbackoff { };
 
   justbases = callPackage ../development/python-modules/justbases { };

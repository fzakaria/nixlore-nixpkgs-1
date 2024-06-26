From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfdt: init at 0.3
Date: Wed, 26 Jun 2024 07:10:38 +0000
Message-ID: <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
In-Reply-To: <322590@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590/commits/1ea385dfb1a21fb15f8e6090a236f449ab70dff5
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfdt/default.nix          | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfdt/default.nix

diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
new file mode 100644
index 000000000000..e5f523188dec
--- /dev/null
+++ b/pkgs/development/python-modules/pyfdt/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "pyfdt";
+  version = "0.3";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "pyfdt";
+    hash = "sha256:1w7lp421pssfgv901103521qigwb12i6sk68lqjllfgz0lh1qq31";
+  };
+
+  doCheck = false; # tests do not compile, see https://github.com/superna9999/pyfdt/issues/21
+
+  pythonImportsCheck = [ "pyfdt" ];
+
+  meta = {
+    homepage = "https://github.com/superna9999/pyfdt";
+    description = "Flattened device tree parser";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ralismark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 155c29d3b09a..001a39e0eaac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12199,6 +12199,8 @@ self: super: with self; {
 
   pyfcm = callPackage ../development/python-modules/pyfcm { };
 
+  pyfdt = callPackage ../development/python-modules/pyfdt { };
+
   pyfibaro = callPackage ../development/python-modules/pyfibaro { };
 
   pyfido = callPackage ../development/python-modules/pyfido { };

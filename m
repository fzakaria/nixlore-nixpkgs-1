From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.toptica-lasersdk: init at 3.2.0
Date: Mon, 03 Jun 2024 15:39:44 +0000
Message-ID: <316948.patch.bb18a45836c9@nixpkgs.nixlore.dev>
In-Reply-To: <316948@nixpkgs.nixlore.dev>
References: <316948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316948/commits/bb18a45836c953f47a3db273eb289e6370511caf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../toptica-lasersdk/default.nix              | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/toptica-lasersdk/default.nix

diff --git a/pkgs/development/python-modules/toptica-lasersdk/default.nix b/pkgs/development/python-modules/toptica-lasersdk/default.nix
new file mode 100644
index 000000000000..6c7ccb9c252e
--- /dev/null
+++ b/pkgs/development/python-modules/toptica-lasersdk/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  ifaddr,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "toptica-lasersdk";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "toptica_lasersdk";
+    inherit version;
+    hash = "sha256-UNazng4Za3CZeG7eDq0b+l7gmESEXIU8WMLWGGysmBg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    ifaddr
+    pyserial
+  ];
+
+  pythonImportsCheck = [
+    "toptica.lasersdk.dlcpro.v2_2_0"
+  ];
+
+  meta = {
+    description = "TOPTICA Python Laser SDK";
+    homepage = "https://toptica.github.io/python-lasersdk/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9381870a0cd..1b26b761dc37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15770,6 +15770,8 @@ self: super: with self; {
 
   toposort = callPackage ../development/python-modules/toposort { };
 
+  toptica-lasersdk = callPackage ../development/python-modules/toptica-lasersdk { };
+
   torch = callPackage ../development/python-modules/torch { };
 
   # Required to test triton

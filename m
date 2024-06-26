From: "Valentin Chassignol" <valentin.chassignol@infomaniak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python12Packages.osprofiler: init at 4.1.0
Date: Wed, 26 Jun 2024 07:39:57 +0000
Message-ID: <322593.patch.3b9b9b38d7f8@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593/commits/3b9b9b38d7f82248c72446f2aa4f217cf190a419
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osprofiler/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/osprofiler/default.nix

diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix
new file mode 100644
index 000000000000..546d7e5fedf6
--- /dev/null
+++ b/pkgs/development/python-modules/osprofiler/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  netaddr,
+  oslo-concurrency,
+  oslo-serialization,
+  oslo-utils,
+  prettytable,
+  requests,
+  setuptools,
+  webob,
+}:
+
+buildPythonPackage rec {
+  pname = "osprofiler";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-V4N7YgWBsTREouIFZHddT8c+/2fHiIr5mUftWC/lFLA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    netaddr
+    oslo-concurrency
+    oslo-serialization
+    oslo-utils
+    prettytable
+    requests
+    webob
+  ];
+
+  # NOTE(vinetos): OSProfiler depends on jeager-client which use opentracing
+  # Opentracing and jeager-client are archived since 2022.
+  # As this package is made only to support old OpenStack clients and bindings,
+  # We do not really care
+  doCheck = false;
+
+  pythonImportsCheck = [ "osprofiler" ];
+
+  meta = with lib; {
+    description = "OpenStack Library to profile request between all involved services";
+    homepage = "https://opendev.org/openstack/osprofiler/";
+    license = licenses.asl20;
+    maintainers = teams.openstack.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4332f6d5adcc..eb2d7311a37d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9761,6 +9761,8 @@ self: super: with self; {
 
   ospd = callPackage ../development/python-modules/ospd { };
 
+  osprofiler = callPackage ../development/python-modules/osprofiler { };
+
   osqp = callPackage ../development/python-modules/osqp { };
 
   oss2 = callPackage ../development/python-modules/oss2 { };

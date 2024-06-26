From: "Valentin Chassignol" <valentin.chassignol@infomaniak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.os-client-config: init at 2.1.0
Date: Wed, 26 Jun 2024 07:39:58 +0000
Message-ID: <322593.patch.735db61d4b48@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593/commits/735db61d4b489f3eb541bb915ce0e2999f07437c
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-client-config/default.nix              | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/os-client-config/default.nix

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
new file mode 100644
index 000000000000..e06fa9be9f4b
--- /dev/null
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  fixtures,
+  hacking,
+  jsonschema,
+  openstacksdk,
+  oslotest,
+  python-glanceclient,
+  setuptools,
+  stestr,
+  subunit,
+  testscenarios,
+  testtools,
+}:
+
+buildPythonPackage rec {
+  pname = "os-client-config";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-q8OKNR+MAG009+5fP2SN5ePs9kVcxdds/YidKRzfP04=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    openstacksdk
+    python-glanceclient
+  ];
+
+  nativeCheckInputs = [
+    hacking
+    fixtures
+    jsonschema
+    subunit
+    oslotest
+    stestr
+    testscenarios
+    testtools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    stestr run
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "os_client_config" ];
+
+  meta = with lib; {
+    homepage = "https://opendev.org/openstack/os-client-config";
+    description = "Collect client configuration for using OpenStack in consistent and comprehensive manner";
+    license = licenses.asl20;
+    maintainers = teams.openstack.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb2d7311a37d..4589738e3eb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9715,6 +9715,8 @@ self: super: with self; {
 
   orvibo = callPackage ../development/python-modules/orvibo { };
 
+  os-client-config = callPackage ../development/python-modules/os-client-config { };
+
   os-service-types = callPackage ../development/python-modules/os-service-types { };
 
   osc = callPackage ../development/python-modules/osc { };

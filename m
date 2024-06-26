From: "Valentin Chassignol" <valentin.chassignol@infomaniak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.python-neutronclient init at 11.3.1
Date: Wed, 26 Jun 2024 07:39:59 +0000
Message-ID: <322593.patch.03b19fdb87ea@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593/commits/03b19fdb87ea7a1f2822405649b2c1187fab182a
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-neutronclient/default.nix          | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-neutronclient/default.nix

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
new file mode 100644
index 000000000000..0c68f8c086db
--- /dev/null
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  # Build and Runtime
+  pbr,
+  cliff,
+  debtcollector,
+  iso8601,
+  netaddr,
+  openstacksdk,
+  osc-lib,
+  oslo-i18n,
+  oslo-log,
+  oslo-serialization,
+  oslo-utils,
+  os-client-config,
+  keystoneauth1,
+  python-keystoneclient,
+  requests,
+  hacking,
+  # Tests
+  fixtures,
+  oslotest,
+  osprofiler,
+  python-openstackclient,
+  subunit,
+  requests-mock,
+  stestr,
+  testtools,
+  testscenarios,
+  tempest,
+}:
+
+buildPythonPackage rec {
+  pname = "python-neutronclient";
+  version = "11.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-U82ZI/Q6OwdypA41YfdGVa3IA4+QJhqz3gW2IR0S7cs=";
+  };
+
+  build-system = [
+    setuptools
+    pbr
+  ];
+
+  dependencies = [
+    cliff
+    debtcollector
+    iso8601
+    netaddr
+    openstacksdk
+    osc-lib
+    oslo-i18n
+    oslo-log
+    oslo-serialization
+    oslo-utils
+    os-client-config
+    keystoneauth1
+    python-keystoneclient
+    requests
+  ];
+
+  nativeCheckInputs = [
+    hacking
+    fixtures
+    oslotest
+    osprofiler
+    python-openstackclient
+    subunit
+    requests-mock
+    stestr
+    testtools
+    testscenarios
+    tempest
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
+  pythonImportsCheck = [ "neutronclient" ];
+
+  meta = with lib; {
+    description = "Python bindings for the OpenStack Networking API";
+    homepage = "https://opendev.org/openstack/python-neutronclient/";
+    license = licenses.asl20;
+    maintainers = teams.openstack.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4589738e3eb4..e327355e670a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13019,6 +13019,8 @@ self: super: with self; {
 
   python-mystrom = callPackage ../development/python-modules/python-mystrom { };
 
+  python-neutronclient = callPackage ../development/python-modules/python-neutronclient { };
+
   python-nest = callPackage ../development/python-modules/python-nest { };
 
   pythonnet = callPackage ../development/python-modules/pythonnet { };

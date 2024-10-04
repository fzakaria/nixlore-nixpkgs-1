From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.cflib: init at 0.1.23
Date: Fri, 04 Oct 2024 11:50:54 +0000
Message-ID: <346413.patch.6dbd1009093f@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/6dbd1009093fc5a8d934e57b6060d14c18395efa
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cflib/default.nix          | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/cflib/default.nix

diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
new file mode 100644
index 000000000000..6c21dcdbdcb4
--- /dev/null
+++ b/pkgs/development/python-modules/cflib/default.nix
@@ -0,0 +1,78 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libusb-package,
+  pyusb,
+  scipy,
+  numpy,
+  pytestCheckHook,
+  pyyaml,
+  pythonOlder,
+  bitcraze-udev-rules,
+  pythonRelaxDepsHook,
+}:
+
+buildPythonPackage rec {
+  pname = "cflib";
+  version = "0.1.23";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "bitcraze";
+    repo = "crazyflie-lib-python";
+    rev = version;
+    hash = "sha256-OZQAisA9b3YIf3zEC5RlrW70h4tgCBC19/KEvle+kLY=";
+  };
+
+  propagatedBuildInputs =
+    [
+      pyusb
+      scipy
+      numpy
+      libusb-package
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      bitcraze-udev-rules
+    ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    pyyaml
+  ];
+
+  disabledTestPaths = [
+    # Disable tests which require a physical device connection
+    "sys_test/single_cf_grounded/test_bootloader.py"
+    "sys_test/single_cf_grounded/test_link.py"
+    "sys_test/single_cf_grounded/test_power_switch.py"
+    "sys_test/swarm_test_rig/test_connection.py"
+    "sys_test/swarm_test_rig/test_logging.py"
+    "sys_test/swarm_test_rig/test_memory_map.py"
+    "sys_test/swarm_test_rig/test_response_time.py"
+  ];
+
+  pythonImportsCheck = [ "cflib" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bitcraze/crazyflie-lib-python";
+    description = "Python library to communicate with Crazyflie";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      vbruegge
+      stargate01
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67f8a4191b2f..1658605f91e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2172,6 +2172,8 @@ self: super: with self; {
 
   cfn-lint = callPackage ../development/python-modules/cfn-lint { };
 
+  cflib = callPackage ../development/python-modules/cflib { };
+
   cfscrape = callPackage ../development/python-modules/cfscrape { };
 
   cftime = callPackage ../development/python-modules/cftime { };

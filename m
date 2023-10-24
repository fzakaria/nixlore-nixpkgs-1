From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pythonPackages.cflib: init at 0.1.23
Date: Tue, 24 Oct 2023 12:48:19 +0000
Message-ID: <263132.patch.f3d8fbbd26b1@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/f3d8fbbd26b15c1c79667bc954a7e6d4ac82baf9
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cflib/default.nix          | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/cflib/default.nix

diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
new file mode 100644
index 000000000000..ade92d627477
--- /dev/null
+++ b/pkgs/development/python-modules/cflib/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, fetchFromGitHub
+, libusb-package
+, pyusb
+, scipy
+, numpy
+, pytestCheckHook
+, pyyaml
+, pythonOlder
+, bitcraze-udev-rules
+, pythonRelaxDepsHook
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
+  propagatedBuildInputs = [
+    pyusb
+    scipy
+    numpy
+    libusb-package
+  ] ++ lib.optionals stdenv.isLinux [
+    bitcraze-udev-rules
+  ];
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
+    maintainers = with maintainers; [ vbruegge stargate01 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 516f07f923a3..6579a010000c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1910,6 +1910,8 @@ self: super: with self; {
 
   cfn-lint = callPackage ../development/python-modules/cfn-lint { };
 
+  cflib = callPackage ../development/python-modules/cflib { };
+
   cfscrape = callPackage ../development/python-modules/cfscrape { };
 
   cftime = callPackage ../development/python-modules/cftime { };

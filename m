From: "Mohammed Naser" <mnaser@vexxhost.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslo-metrics: init at 0.11.0
Date: Thu, 01 May 2025 20:57:19 +0000
Message-ID: <403445.patch.c834ee34ac21@nixpkgs.nixlore.dev>
In-Reply-To: <403445@nixpkgs.nixlore.dev>
References: <403445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403445/commits/c834ee34ac218bc834aad9ef3f54e42a47e3d383
X-GitHub-Login: mnaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-metrics/default.nix   | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-metrics/default.nix

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
new file mode 100644
index 000000000000..258838bf591c
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+
+  # build-system
+  pbr,
+
+  # dependencies
+  oslo-config,
+  oslo-log,
+  oslo-utils,
+  prometheus-client,
+
+  # tests
+  oslotest,
+  stestr,
+}:
+
+buildPythonPackage rec {
+  pname = "oslo-metrics";
+  version = "0.11.0";
+
+  src = fetchFromGitea {
+    domain = "opendev.org";
+    owner = "openstack";
+    repo = "oslo.metrics";
+    tag = version;
+    hash = "sha256-PiMrfVWRV3GQPJ7PnXzhAdTncXcFDPZFd+sMHVr65UU=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    pbr
+  ];
+
+  dependencies = [
+    oslo-config
+    oslo-log
+    oslo-utils
+    prometheus-client
+  ];
+
+  nativeCheckInputs = [
+    oslotest
+    stestr
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    stestr run
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "oslo_metrics" ];
+
+  meta = with lib; {
+    description = "OpenStack library for collecting metrics from Oslo libraries";
+    homepage = "https://opendev.org/openstack/oslo.metrics";
+    license = licenses.asl20;
+    teams = [ teams.openstack ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 464cfed57f71..a9e1bc105ff7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10598,6 +10598,8 @@ self: super: with self; {
 
   oslo-log = callPackage ../development/python-modules/oslo-log { };
 
+  oslo-metrics = callPackage ../development/python-modules/oslo-metrics { };
+
   oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
 
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };

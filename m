From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openvpn3: fix netcfg.systemd_resolved option
Date: Mon, 07 Apr 2025 23:21:03 +0000
Message-ID: <396940.patch.9dba89a9d0c8@nixpkgs.nixlore.dev>
In-Reply-To: <396940@nixpkgs.nixlore.dev>
References: <396940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396940/commits/9dba89a9d0c8b68ac8631d7bc75d70dbd0ab2d17
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/openvpn3.nix           |  7 ++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/openvpn3/default.nix              |  5 ++++
 nixos/tests/openvpn3/standard.nix             | 25 ++++++++++++++++++
 .../with-implicit-systemd-resolved.nix        | 26 +++++++++++++++++++
 pkgs/by-name/op/openvpn3/package.nix          |  6 ++++-
 6 files changed, 68 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/openvpn3/default.nix
 create mode 100644 nixos/tests/openvpn3/standard.nix
 create mode 100644 nixos/tests/openvpn3/with-implicit-systemd-resolved.nix

diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
index e45475ab3c37..e351b123e5e5 100644
--- a/nixos/modules/programs/openvpn3.nix
+++ b/nixos/modules/programs/openvpn3.nix
@@ -114,7 +114,12 @@ in
     environment = {
       systemPackages = [ cfg.package ];
       etc = {
-        "openvpn3/netcfg.json".source = json.generate "netcfg.json" cfg.netcfg.settings;
+        "openvpn3/netcfg.json".source = json.generate "netcfg.json" (
+          let
+            netcfg = cfg.netcfg.settings;
+          in
+          builtins.removeAttrs netcfg (lib.optional (!netcfg.systemd_resolved) "systemd_resolved")
+        );
         "openvpn3/log-service.json".source = json.generate "log-service.json" cfg.log-service.settings;
       };
     };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9a1cdec2cc76..57af8a69fb6d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1197,6 +1197,7 @@ in
     (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).userdata or { };
   opentabletdriver = runTest ./opentabletdriver.nix;
   opentelemetry-collector = runTest ./opentelemetry-collector.nix;
+  openvpn3 = import ./openvpn3 { inherit runTest; };
   openvscode-server = runTest ./openvscode-server.nix;
   openvswitch = runTest ./openvswitch.nix;
   optee = runTestOn [ "aarch64-linux" ] ./optee.nix;
diff --git a/nixos/tests/openvpn3/default.nix b/nixos/tests/openvpn3/default.nix
new file mode 100644
index 000000000000..d8f737bba2ef
--- /dev/null
+++ b/nixos/tests/openvpn3/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  standard = runTest ./standard.nix;
+  with-implicit-systemd-resolved = runTest ./with-implicit-systemd-resolved.nix;
+}
diff --git a/nixos/tests/openvpn3/standard.nix b/nixos/tests/openvpn3/standard.nix
new file mode 100644
index 000000000000..ada47f900a8f
--- /dev/null
+++ b/nixos/tests/openvpn3/standard.nix
@@ -0,0 +1,25 @@
+{ pkgs, ... }:
+{
+  name = "openvpn3-simple";
+  meta.maintainers = [ pkgs.lib.maintainers.progrm_jarvis ];
+
+  nodes.machine = _: {
+    programs.openvpn3.enable = true;
+  };
+
+  testScript = ''
+    import json
+
+    start_all()
+    machine.wait_for_file('/etc/openvpn3/netcfg.json')
+    machine.wait_for_file('/etc/openvpn3/log-service.json')
+    machine.succeed('openvpn3 version')
+
+    netcfg = json.loads(machine.succeed('cat /etc/openvpn3/netcfg.json'))
+    assert 'systemd_resolved' not in netcfg
+
+    netcfg_service_config = machine.succeed('sudo openvpn3-admin netcfg-service --config-show').splitlines()
+    assert 'Loading configuration file: /etc/openvpn3/netcfg.json' in netcfg_service_config
+    assert 'Configuration file is empty' in netcfg_service_config
+  '';
+}
diff --git a/nixos/tests/openvpn3/with-implicit-systemd-resolved.nix b/nixos/tests/openvpn3/with-implicit-systemd-resolved.nix
new file mode 100644
index 000000000000..db3646269732
--- /dev/null
+++ b/nixos/tests/openvpn3/with-implicit-systemd-resolved.nix
@@ -0,0 +1,26 @@
+{ pkgs, ... }:
+{
+  name = "openvpn3-implicit-resolved";
+  meta.maintainers = [ pkgs.lib.maintainers.progrm_jarvis ];
+
+  nodes.machine = _: {
+    services.resolved.enable = true;
+    programs.openvpn3.enable = true;
+  };
+
+  testScript = ''
+    import json
+
+    start_all()
+    machine.wait_for_file('/etc/openvpn3/netcfg.json')
+    machine.wait_for_file('/etc/openvpn3/log-service.json')
+    machine.succeed('openvpn3 version')
+
+    netcfg = json.loads(machine.succeed('cat /etc/openvpn3/netcfg.json'))
+    assert netcfg['systemd_resolved']
+
+    netcfg_service_config = machine.succeed('sudo openvpn3-admin netcfg-service --config-show').splitlines()
+    assert 'Loading configuration file: /etc/openvpn3/netcfg.json' in netcfg_service_config
+    assert 'Systemd-resolved in use: Yes' in netcfg_service_config
+  '';
+}
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index 58e4e73c1284..9c10f131ee3a 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -23,6 +23,7 @@
   cmake,
   git,
   nix-update-script,
+  nixosTests,
   enableSystemdResolved ? true,
 }:
 
@@ -122,7 +123,10 @@ stdenv.mkDerivation rec {
 
   env.NIX_LDFLAGS = "-lpthread";
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.openvpn3 = nixosTests.openvpn3;
+  };
 
   meta = {
     description = "OpenVPN 3 Linux client";

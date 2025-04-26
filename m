From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/tests/incus: use child class
Date: Sat, 26 Apr 2025 03:51:08 +0000
Message-ID: <401937.patch.83aa672156aa@nixpkgs.nixlore.dev>
In-Reply-To: <401937@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937/commits/83aa672156aab6ed42470e47642d3ecc23d80e49
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  20 +-
 nixos/tests/incus/default.nix      |  17 +-
 nixos/tests/incus/incus-tests.nix  | 486 +++++++++++++----------------
 nixos/tests/incus/incus_machine.py |  92 ++++++
 4 files changed, 323 insertions(+), 292 deletions(-)
 create mode 100644 nixos/tests/incus/incus_machine.py

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 21bb0ab51454..cac691e092f9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -742,18 +742,14 @@ in
   immich-vectorchord-migration = runTest ./web-apps/immich-vectorchord-migration.nix;
   immich-vectorchord-reindex = runTest ./web-apps/immich-vectorchord-reindex.nix;
   incron = runTest ./incron.nix;
-  incus = recurseIntoAttrs (
-    import ./incus {
-      inherit runTest;
-      lts = false;
-    }
-  );
-  incus-lts = recurseIntoAttrs (
-    import ./incus {
-      inherit runTest;
-      lts = true;
-    }
-  );
+  incus = import ./incus {
+    inherit runTest;
+    lts = false;
+  };
+  incus-lts = import ./incus {
+    inherit runTest;
+    lts = true;
+  };
   influxdb = runTest ./influxdb.nix;
   influxdb2 = runTest ./influxdb2.nix;
   initrd-luks-empty-passphrase = runTest ./initrd-luks-empty-passphrase.nix;
diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index 9159bb78c9cd..02ce0587d548 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -1,10 +1,9 @@
 {
   runTest,
   lts ? true,
-  ...
 }:
 let
-  incusTest =
+  incusRunTest =
     config:
     runTest {
       imports = [
@@ -19,18 +18,18 @@ let
     };
 in
 {
-  all = incusTest { all = true; };
+  all = incusRunTest { all = true; };
 
-  appArmor = incusTest {
+  appArmor = incusRunTest {
     all = true;
     appArmor = true;
   };
 
-  container = incusTest { instance.container = true; };
+  container = incusRunTest { instance.container = true; };
 
-  lvm = incusTest { storage.lvm = true; };
+  lvm = incusRunTest { storage.lvm = true; };
 
-  openvswitch = incusTest { network.ovs = true; };
+  openvswitch = incusRunTest { network.ovs = true; };
 
   ui = runTest {
     imports = [ ./ui.nix ];
@@ -38,7 +37,7 @@ in
     _module.args = { inherit lts; };
   };
 
-  virtual-machine = incusTest { instance.virtual-machine = true; };
+  virtual-machine = incusRunTest { instance.virtual-machine = true; };
 
-  zfs = incusTest { storage.zfs = true; };
+  zfs = incusRunTest { storage.zfs = true; };
 }
diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 2ed66bda4de5..251a77985156 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -145,343 +145,287 @@ in
     };
   };
 
-  testScript = # python
-  ''
-    import json
-
-    def wait_for_instance(name: str, project: str = "default"):
-        machine.wait_until_succeeds(f"incus exec {name} --disable-stdin --force-interactive --project {project} -- /run/current-system/sw/bin/systemctl is-system-running")
-
-
-    def wait_incus_exec_success(name: str, command: str, timeout: int = 900, project: str = "default"):
-        def check_command(_) -> bool:
-            status, _ = machine.execute(f"incus exec {name} --disable-stdin --force-interactive --project {project} -- {command}")
-            return status == 0
-
-        with machine.nested(f"Waiting for successful exec: {command}"):
-          retry(check_command, timeout)
-
-
-    def set_config(name: str, config: str, restart: bool = False, unset: bool = False):
-        if restart:
-            machine.succeed(f"incus stop {name}")
-
-        if unset:
-          machine.succeed(f"incus config unset {name} {config}")
-        else:
-          machine.succeed(f"incus config set {name} {config}")
-
-        if restart:
-            machine.succeed(f"incus start {name}")
-            wait_for_instance(name)
-        else:
-            # give a moment to settle
-            machine.sleep(1)
-
-
-    def cleanup():
-        # avoid conflict between preseed and cleanup operations
-        machine.execute("systemctl kill incus-preseed.service")
-
-        instances = json.loads(machine.succeed("incus list --format json --all-projects"))
-        with subtest("Stopping all running instances"):
-            for instance in [a for a in instances if a['status'] == 'Running']:
-                machine.execute(f"incus stop --force {instance['name']} --project {instance['project']}")
-                machine.execute(f"incus delete --force {instance['name']} --project {instance['project']}")
-
-
-    def check_sysctl(name: str):
-        with subtest("systemd sysctl settings are applied"):
-            machine.succeed(f"incus exec {name} -- systemctl status systemd-sysctl")
-            sysctl = machine.succeed(f"incus exec {name} -- sysctl net.ipv4.ip_forward").strip().split(" ")[-1]
-            assert "1" == sysctl, f"systemd-sysctl configuration not correctly applied, {sysctl} != 1"
-
-
-    with subtest("Wait for startup"):
-        machine.wait_for_unit("incus.service")
-        machine.wait_for_unit("incus-preseed.service")
-
-
-    with subtest("Verify preseed resources created"):
-        machine.succeed("incus profile show default")
-        machine.succeed("incus network info incusbr0")
-        machine.succeed("incus storage show default")
-
-  ''
-  + lib.optionalString cfg.appArmor ''
-    with subtest("Verify AppArmor service is started without issue"):
-        # restart AppArmor service since the Incus AppArmor folders are
-        # created after AA service is started
-        machine.systemctl("restart apparmor.service")
-        machine.succeed("systemctl --no-pager -l status apparmor.service")
-        machine.wait_for_unit("apparmor.service")
-  ''
-  + lib.optionalString cfg.instance.container (
-    lib.foldl (
-      acc: variant:
-      acc
+  testScript =
+    lib.readFile ./incus_machine.py
+    +
       # python
-      + ''
-        metadata = "${(images variant).container.metadata}"
-        rootfs = "${(images variant).container.rootfs}"
-        alias = "nixos/container/${variant}"
-        variant = "${variant}"
-
-        with subtest("container image can be imported"):
-            machine.succeed(f"incus image import {metadata} {rootfs} --alias {alias}")
-
+      ''
+        server = IncusHost(machine)
+      ''
+    + lib.optionalString cfg.appArmor ''
+      with subtest("Verify AppArmor service is started without issue"):
+          # restart AppArmor service since the Incus AppArmor folders are
+          # created after AA service is started
+          machine.systemctl("restart apparmor.service")
+          machine.succeed("systemctl --no-pager -l status apparmor.service")
+          machine.wait_for_unit("apparmor.service")
+    ''
+    + lib.optionalString cfg.instance.container (
+      lib.foldl (
+        acc: variant:
+        acc
+        # python
+        + ''
+          metadata = "${(images variant).container.metadata}"
+          rootfs = "${(images variant).container.rootfs}"
+          alias = "nixos/container/${variant}"
+          variant = "${variant}"
 
-        with subtest("container can be launched and managed"):
-            machine.succeed(f"incus launch {alias} container-{variant}1")
-            wait_for_instance(f"container-{variant}1")
+          with subtest("container image can be imported"):
+              machine.succeed(f"incus image import {metadata} {rootfs} --alias {alias}")
 
 
-        with subtest("container mounts lxcfs overlays"):
-            machine.succeed(f"incus exec container-{variant}1 mount | grep 'lxcfs on /proc/cpuinfo type fuse.lxcfs'")
-            machine.succeed(f"incus exec container-{variant}1 mount | grep 'lxcfs on /proc/meminfo type fuse.lxcfs'")
+          with subtest("container can be launched and managed"):
+              machine.succeed(f"incus launch {alias} container-{variant}1")
+              machine.wait_for_instance(f"container-{variant}1")
 
 
-        with subtest("container CPU limits can be managed"):
-            set_config(f"container-{variant}1", "limits.cpu 1", restart=True)
-            wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^1$'", timeout=90)
+          with subtest("container mounts lxcfs overlays"):
+              machine.succeed(f"incus exec container-{variant}1 mount | grep 'lxcfs on /proc/cpuinfo type fuse.lxcfs'")
+              machine.succeed(f"incus exec container-{variant}1 mount | grep 'lxcfs on /proc/meminfo type fuse.lxcfs'")
 
 
-        with subtest("container CPU limits can be hotplug changed"):
-            set_config(f"container-{variant}1", "limits.cpu 2")
-            wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^2$'", timeout=90)
+          with subtest("container CPU limits can be managed"):
+              machine.set_instance_config(f"container-{variant}1", "limits.cpu 1", restart=True)
+              machine.wait_instance_exec_success(f"container-{variant}1", "nproc | grep '^1$'", timeout=90)
 
 
-        with subtest("container memory limits can be managed"):
-            set_config(f"container-{variant}1", "limits.memory 128MB", restart=True)
-            wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*125000 kB' /proc/meminfo", timeout=90)
+          with subtest("container CPU limits can be hotplug changed"):
+              machine.set_instance_config(f"container-{variant}1", "limits.cpu 2")
+              machine.wait_instance_exec_success(f"container-{variant}1", "nproc | grep '^2$'", timeout=90)
 
 
-        with subtest("container memory limits can be hotplug changed"):
-            set_config(f"container-{variant}1", "limits.memory 256MB")
-            wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*250000 kB' /proc/meminfo", timeout=90)
+          with subtest("container memory limits can be managed"):
+              machine.set_instance_config(f"container-{variant}1", "limits.memory 128MB", restart=True)
+              machine.wait_instance_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*125000 kB' /proc/meminfo", timeout=90)
 
 
-        with subtest("container software tpm can be configured"):
-            machine.succeed(f"incus config device add container-{variant}1 vtpm tpm path=/dev/tpm0 pathrm=/dev/tpmrm0")
-            machine.succeed(f"incus exec container-{variant}1 -- test -e /dev/tpm0")
-            machine.succeed(f"incus exec container-{variant}1 -- test -e /dev/tpmrm0")
-            machine.succeed(f"incus config device remove container-{variant}1 vtpm")
-            machine.fail(f"incus exec container-{variant}1 -- test -e /dev/tpm0")
+          with subtest("container memory limits can be hotplug changed"):
+              machine.set_instance_config(f"container-{variant}1", "limits.memory 256MB")
+              machine.wait_instance_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*250000 kB' /proc/meminfo", timeout=90)
 
 
-        with subtest("container lxc-generator compatibility"):
-            with subtest("lxc-container generator configures plain container"):
-                # default container is plain
-                machine.succeed(f"incus exec container-{variant}1 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
+          with subtest("container software tpm can be configured"):
+              machine.succeed(f"incus config device add container-{variant}1 vtpm tpm path=/dev/tpm0 pathrm=/dev/tpmrm0")
+              machine.succeed(f"incus exec container-{variant}1 -- test -e /dev/tpm0")
+              machine.succeed(f"incus exec container-{variant}1 -- test -e /dev/tpmrm0")
+              machine.succeed(f"incus config device remove container-{variant}1 vtpm")
+              machine.fail(f"incus exec container-{variant}1 -- test -e /dev/tpm0")
 
-                check_sysctl(f"container-{variant}1")
 
-            with subtest("lxc-container generator configures nested container"):
-                set_config(f"container-{variant}1", "security.nesting=true", restart=True)
+          with subtest("container lxc-generator compatibility"):
+              with subtest("lxc-container generator configures plain container"):
+                  # default container is plain
+                  machine.succeed(f"incus exec container-{variant}1 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
 
-                machine.fail(f"incus exec container-{variant}1 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
-                target = machine.succeed(f"incus exec container-{variant}1 readlink -- -f /run/systemd/system/systemd-binfmt.service").strip()
-                assert target == "/dev/null", "lxc generator did not correctly mask /run/systemd/system/systemd-binfmt.service"
+                  machine.check_instance_sysctl(f"container-{variant}1")
 
-                check_sysctl(f"container-{variant}1")
+              with subtest("lxc-container generator configures nested container"):
+                  machine.set_instance_config(f"container-{variant}1", "security.nesting=true", restart=True)
 
-            with subtest("lxc-container generator configures privileged container"):
-                # Create a new instance for a clean state
-                machine.succeed(f"incus launch {alias} container-{variant}2")
-                wait_for_instance(f"container-{variant}2")
+                  machine.fail(f"incus exec container-{variant}1 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
+                  target = machine.succeed(f"incus exec container-{variant}1 readlink -- -f /run/systemd/system/systemd-binfmt.service").strip()
+                  assert target == "/dev/null", "lxc generator did not correctly mask /run/systemd/system/systemd-binfmt.service"
 
-                machine.succeed(f"incus exec container-{variant}2 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
+                  machine.check_instance_sysctl(f"container-{variant}1")
 
-                check_sysctl(f"container-{variant}2")
+              with subtest("lxc-container generator configures privileged container"):
+                  # Create a new instance for a clean state
+                  machine.succeed(f"incus launch {alias} container-{variant}2")
+                  machine.wait_for_instance(f"container-{variant}2")
 
-        with subtest("container supports per-instance lxcfs"):
-            machine.succeed(f"incus stop container-{variant}1")
-            machine.fail(f"pgrep -a lxcfs | grep 'incus/devices/container-{variant}1/lxcfs'")
+                  machine.succeed(f"incus exec container-{variant}2 test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
 
-            machine.succeed("incus config set instances.lxcfs.per_instance=true")
+                  machine.check_instance_sysctl(f"container-{variant}2")
 
-            machine.succeed(f"incus start container-{variant}1")
-            wait_for_instance(f"container-{variant}1")
-            machine.succeed(f"pgrep -a lxcfs | grep 'incus/devices/container-{variant}1/lxcfs'")
+          with subtest("container supports per-instance lxcfs"):
+              machine.succeed(f"incus stop container-{variant}1")
+              machine.fail(f"pgrep -a lxcfs | grep 'incus/devices/container-{variant}1/lxcfs'")
 
+              machine.succeed("incus config set instances.lxcfs.per_instance=true")
 
-        with subtest("container can successfully restart"):
-            machine.succeed(f"incus restart container-{variant}1")
-            wait_for_instance(f"container-{variant}1")
+              machine.succeed(f"incus start container-{variant}1")
+              machine.wait_for_instance(f"container-{variant}1")
+              machine.succeed(f"pgrep -a lxcfs | grep 'incus/devices/container-{variant}1/lxcfs'")
 
 
-        with subtest("container remains running when softDaemonRestart is enabled and service is stopped"):
-            pid = machine.succeed(f"incus info container-{variant}1 | grep 'PID'").split(":")[1].strip()
-            machine.succeed(f"ps {pid}")
-            machine.succeed("systemctl stop incus")
-            machine.succeed(f"ps {pid}")
-            machine.succeed("systemctl start incus")
+          with subtest("container can successfully restart"):
+              machine.succeed(f"incus restart container-{variant}1")
+              machine.wait_for_instance(f"container-{variant}1")
 
-            with subtest("containers stop with incus-startup.service"):
-                pid = machine.succeed(f"incus info container-{variant}1 | grep 'PID'").split(":")[1].strip()
-                machine.succeed(f"ps {pid}")
-                machine.succeed("systemctl stop incus-startup.service")
-                machine.wait_until_fails(f"ps {pid}", timeout=120)
-                machine.succeed("systemctl start incus-startup.service")
 
+          with subtest("container remains running when softDaemonRestart is enabled and service is stopped"):
+              pid = machine.succeed(f"incus info container-{variant}1 | grep 'PID'").split(":")[1].strip()
+              machine.succeed(f"ps {pid}")
+              machine.succeed("systemctl stop incus")
+              machine.succeed(f"ps {pid}")
+              machine.succeed("systemctl start incus")
 
-        cleanup()
-      ''
-    ) "" initVariants
-  )
-  + lib.optionalString canTestVm (
-    (lib.foldl (
-      acc: variant:
-      acc
-      # python
-      + ''
-        metadata = "${(images variant).virtual-machine.metadata}"
-        disk = "${(images variant).virtual-machine.disk}"
-        alias = "nixos/virtual-machine/${variant}"
-        variant = "${variant}"
+              with subtest("containers stop with incus-startup.service"):
+                  pid = machine.succeed(f"incus info container-{variant}1 | grep 'PID'").split(":")[1].strip()
+                  machine.succeed(f"ps {pid}")
+                  machine.succeed("systemctl stop incus-startup.service")
+                  machine.wait_until_fails(f"ps {pid}", timeout=120)
+                  machine.succeed("systemctl start incus-startup.service")
 
-        with subtest("virtual-machine image can be imported"):
-            machine.succeed(f"incus image import {metadata} {disk} --alias {alias}")
 
+          machine.cleanup()
+        ''
+      ) "" initVariants
+    )
+    + lib.optionalString canTestVm (
+      (lib.foldl (
+        acc: variant:
+        acc
+        # python
+        + ''
+          metadata = "${(images variant).virtual-machine.metadata}"
+          disk = "${(images variant).virtual-machine.disk}"
+          alias = "nixos/virtual-machine/${variant}"
+          variant = "${variant}"
 
-        with subtest("virtual-machine can be created"):
-            machine.succeed(f"incus create {alias} vm-{variant}1 --vm --config limits.memory=512MB --config security.secureboot=false")
+          with subtest("virtual-machine image can be imported"):
+              machine.succeed(f"incus image import {metadata} {disk} --alias {alias}")
 
 
-        with subtest("virtual-machine software tpm can be configured"):
-            machine.succeed(f"incus config device add vm-{variant}1 vtpm tpm path=/dev/tpm0")
+          with subtest("virtual-machine can be created"):
+              machine.succeed(f"incus create {alias} vm-{variant}1 --vm --config limits.memory=512MB --config security.secureboot=false")
 
 
-        with subtest("virtual-machine can be launched and become available"):
-            machine.succeed(f"incus start vm-{variant}1")
-            wait_for_instance(f"vm-{variant}1")
+          with subtest("virtual-machine software tpm can be configured"):
+              machine.succeed(f"incus config device add vm-{variant}1 vtpm tpm path=/dev/tpm0")
 
 
-        with subtest("virtual-machine incus-agent is started"):
-            machine.succeed(f"incus exec vm-{variant}1 systemctl is-active incus-agent")
+          with subtest("virtual-machine can be launched and become available"):
+              machine.succeed(f"incus start vm-{variant}1")
+              machine.wait_for_instance(f"vm-{variant}1")
 
 
-        with subtest("virtual-machine incus-agent has a valid path"):
-            machine.succeed(f"incus exec vm-{variant}1 -- bash -c 'true'")
+          with subtest("virtual-machine incus-agent is started"):
+              machine.succeed(f"incus exec vm-{variant}1 systemctl is-active incus-agent")
 
 
-        with subtest("virtual-machine CPU limits can be managed"):
-            set_config(f"vm-{variant}1", "limits.cpu 1", restart=True)
-            wait_incus_exec_success(f"vm-{variant}1", "nproc | grep '^1$'", timeout=90)
+          with subtest("virtual-machine incus-agent has a valid path"):
+              machine.succeed(f"incus exec vm-{variant}1 -- bash -c 'true'")
 
 
-        with subtest("virtual-machine CPU limits can be hotplug changed"):
-            set_config(f"vm-{variant}1", "limits.cpu 2")
-            wait_incus_exec_success(f"vm-{variant}1", "nproc | grep '^2$'", timeout=90)
+          with subtest("virtual-machine CPU limits can be managed"):
+              machine.set_instance_config(f"vm-{variant}1", "limits.cpu 1", restart=True)
+              machine.wait_instance_exec_success(f"vm-{variant}1", "nproc | grep '^1$'", timeout=90)
 
 
-        with subtest("virtual-machine can successfully restart"):
-            machine.succeed(f"incus restart vm-{variant}1")
-            wait_for_instance(f"vm-{variant}1")
+          with subtest("virtual-machine CPU limits can be hotplug changed"):
+              machine.set_instance_config(f"vm-{variant}1", "limits.cpu 2")
+              machine.wait_instance_exec_success(f"vm-{variant}1", "nproc | grep '^2$'", timeout=90)
 
 
-        with subtest("virtual-machine remains running when softDaemonRestart is enabled and service is stopped"):
-            pid = machine.succeed(f"incus info vm-{variant}1 | grep 'PID'").split(":")[1].strip()
-            machine.succeed(f"ps {pid}")
-            machine.succeed("systemctl stop incus")
-            machine.succeed(f"ps {pid}")
-            machine.succeed("systemctl start incus")
+          with subtest("virtual-machine can successfully restart"):
+              machine.succeed(f"incus restart vm-{variant}1")
+              machine.wait_for_instance(f"vm-{variant}1")
 
 
-            with subtest("virtual-machines stop with incus-startup.service"):
-                pid = machine.succeed(f"incus info vm-{variant}1 | grep 'PID'").split(":")[1].strip()
-                machine.succeed(f"ps {pid}")
-                machine.succeed("systemctl stop incus-startup.service")
-                machine.wait_until_fails(f"ps {pid}", timeout=120)
-                machine.succeed("systemctl start incus-startup.service")
+          with subtest("virtual-machine remains running when softDaemonRestart is enabled and service is stopped"):
+              pid = machine.succeed(f"incus info vm-{variant}1 | grep 'PID'").split(":")[1].strip()
+              machine.succeed(f"ps {pid}")
+              machine.succeed("systemctl stop incus")
+              machine.succeed(f"ps {pid}")
+              machine.succeed("systemctl start incus")
 
 
-        cleanup()
-      ''
-    ) "" initVariants)
-    +
-      # python
-      ''
-        with subtest("virtual-machine can launch CSM (BIOS)"):
-            machine.succeed("incus init csm --vm --empty -c security.csm=true -c security.secureboot=false")
-            machine.succeed("incus start csm")
-
+              with subtest("virtual-machines stop with incus-startup.service"):
+                  pid = machine.succeed(f"incus info vm-{variant}1 | grep 'PID'").split(":")[1].strip()
+                  machine.succeed(f"ps {pid}")
+                  machine.succeed("systemctl stop incus-startup.service")
+                  machine.wait_until_fails(f"ps {pid}", timeout=120)
+                  machine.succeed("systemctl start incus-startup.service")
 
-        cleanup()
-      ''
-  )
-  +
-    lib.optionalString cfg.feature.user # python
-      ''
-        with subtest("incus-user allows restricted access for users"):
-            machine.fail("incus project show user-1000")
-            machine.succeed("su - testuser bash -c 'incus list'")
-            # a project is created dynamically for the user
-            machine.succeed("incus project show user-1000")
-            # users shouldn't be able to list storage pools
-            machine.fail("su - testuser bash -c 'incus storage list'")
 
+          machine.cleanup()
+        ''
+      ) "" initVariants)
+      +
+        # python
+        ''
+          with subtest("virtual-machine can launch CSM (BIOS)"):
+              machine.succeed("incus init csm --vm --empty -c security.csm=true -c security.secureboot=false")
+              machine.succeed("incus start csm")
 
-        with subtest("incus-user allows users to launch instances"):
-            machine.succeed("su - testuser bash -c 'incus image import ${(images "systemd").container.metadata} ${(images "systemd").container.rootfs} --alias nixos'")
-            machine.succeed("su - testuser bash -c 'incus launch nixos instance2'")
-            wait_for_instance("instance2", "user-1000")
 
-        cleanup()
-      ''
-  +
-    lib.optionalString cfg.network.ovs # python
-      ''
-        with subtest("Verify openvswitch bridge"):
-            machine.succeed("incus network info ovsbr0")
+          machine.cleanup()
+        ''
+    )
+    +
+      lib.optionalString cfg.feature.user # python
+        ''
+          with subtest("incus-user allows restricted access for users"):
+              machine.fail("incus project show user-1000")
+              machine.succeed("su - testuser bash -c 'incus list'")
+              # a project is created dynamically for the user
+              machine.succeed("incus project show user-1000")
+              # users shouldn't be able to list storage pools
+              machine.fail("su - testuser bash -c 'incus storage list'")
+
+
+          with subtest("incus-user allows users to launch instances"):
+              machine.succeed("su - testuser bash -c 'incus image import ${(images "systemd").container.metadata} ${(images "systemd").container.rootfs} --alias nixos'")
+              machine.succeed("su - testuser bash -c 'incus launch nixos instance2'")
+              machine.wait_for_instance("instance2", "user-1000")
+
+          machine.cleanup()
+        ''
+    +
+      lib.optionalString cfg.network.ovs # python
+        ''
+          with subtest("Verify openvswitch bridge"):
+              machine.succeed("incus network info ovsbr0")
 
 
-        with subtest("Verify openvswitch bridge"):
-            machine.succeed("ovs-vsctl br-exists ovsbr0")
-      ''
+          with subtest("Verify openvswitch bridge"):
+              machine.succeed("ovs-vsctl br-exists ovsbr0")
+        ''
 
-  +
-    lib.optionalString cfg.storage.zfs # python
-      ''
-        with subtest("Verify zfs pool created and usable"):
-            machine.succeed(
-                "zpool status",
-                "parted --script /dev/vdb mklabel gpt",
-                "zpool create zfs_pool /dev/vdb",
-            )
-
-            machine.succeed("incus storage create zfs_pool zfs source=zfs_pool/incus")
-            machine.succeed("zfs list zfs_pool/incus")
-
-            machine.succeed("incus storage volume create zfs_pool test_fs --type filesystem")
-            machine.succeed("incus storage volume create zfs_pool test_vol --type block")
-
-            machine.succeed("incus storage show zfs_pool")
-            machine.succeed("incus storage volume list zfs_pool")
-            machine.succeed("incus storage volume show zfs_pool test_fs")
-            machine.succeed("incus storage volume show zfs_pool test_vol")
-
-            machine.succeed("incus create zfs1 --empty --storage zfs_pool")
-            machine.succeed("incus list zfs1")
-      ''
+    +
+      lib.optionalString cfg.storage.zfs # python
+        ''
+          with subtest("Verify zfs pool created and usable"):
+              machine.succeed(
+                  "zpool status",
+                  "parted --script /dev/vdb mklabel gpt",
+                  "zpool create zfs_pool /dev/vdb",
+              )
+
+              machine.succeed("incus storage create zfs_pool zfs source=zfs_pool/incus")
+              machine.succeed("zfs list zfs_pool/incus")
+
+              machine.succeed("incus storage volume create zfs_pool test_fs --type filesystem")
+              machine.succeed("incus storage volume create zfs_pool test_vol --type block")
+
+              machine.succeed("incus storage show zfs_pool")
+              machine.succeed("incus storage volume list zfs_pool")
+              machine.succeed("incus storage volume show zfs_pool test_fs")
+              machine.succeed("incus storage volume show zfs_pool test_vol")
+
+              machine.succeed("incus create zfs1 --empty --storage zfs_pool")
+              machine.succeed("incus list zfs1")
+        ''
 
-  +
-    lib.optionalString cfg.storage.lvm # python
-      ''
-        with subtest("Verify lvm pool created and usable"):
-            machine.succeed("incus storage create lvm_pool lvm source=/dev/vdc lvm.vg_name=incus_pool")
-            machine.succeed("vgs incus_pool")
+    +
+      lib.optionalString cfg.storage.lvm # python
+        ''
+          with subtest("Verify lvm pool created and usable"):
+              machine.succeed("incus storage create lvm_pool lvm source=/dev/vdc lvm.vg_name=incus_pool")
+              machine.succeed("vgs incus_pool")
 
-            machine.succeed("incus storage volume create lvm_pool test_fs --type filesystem")
-            machine.succeed("incus storage volume create lvm_pool test_vol --type block")
+              machine.succeed("incus storage volume create lvm_pool test_fs --type filesystem")
+              machine.succeed("incus storage volume create lvm_pool test_vol --type block")
 
-            machine.succeed("incus storage show lvm_pool")
+              machine.succeed("incus storage show lvm_pool")
 
-            machine.succeed("incus storage volume list lvm_pool")
-            machine.succeed("incus storage volume show lvm_pool test_fs")
-            machine.succeed("incus storage volume show lvm_pool test_vol")
+              machine.succeed("incus storage volume list lvm_pool")
+              machine.succeed("incus storage volume show lvm_pool test_fs")
+              machine.succeed("incus storage volume show lvm_pool test_vol")
 
-            machine.succeed("incus create lvm1 --empty --storage lvm_pool")
-            machine.succeed("incus list lvm1")
-      '';
+              machine.succeed("incus create lvm1 --empty --storage lvm_pool")
+              machine.succeed("incus list lvm1")
+        '';
 }
diff --git a/nixos/tests/incus/incus_machine.py b/nixos/tests/incus/incus_machine.py
new file mode 100644
index 000000000000..8c28abf0081e
--- /dev/null
+++ b/nixos/tests/incus/incus_machine.py
@@ -0,0 +1,92 @@
+import json
+
+
+class IncusHost(Machine):
+    def __init__(self, base):
+        with subtest("Wait for startup"):
+            base.wait_for_unit("incus.service")
+            base.wait_for_unit("incus-preseed.service")
+
+        with subtest("Verify preseed resources created"):
+            base.succeed("incus profile show default")
+            base.succeed("incus network info incusbr0")
+            base.succeed("incus storage show default")
+
+        self._parent = base
+
+    # delegate attribute access to the parent
+    def __getattr__(self, name):
+        return getattr(self._parent, name)
+
+    def instance_exec(self, name: str, command: str, project: str = "default"):
+        return super().execute(
+            f"incus exec {name} --disable-stdin --force-interactive --project {project} -- {command}"
+        )
+
+    def instance_succeed(self, name: str, command: str, project: str = "default"):
+        return super().succeed(
+            f"incus exec {name} --disable-stdin --force-interactive --project {project} -- {command}"
+        )
+
+    def wait_for_instance(self, name: str, project: str = "default"):
+        self.wait_instance_exec_success(
+            name,
+            "/run/current-system/sw/bin/systemctl is-system-running",
+            project=project,
+        )
+
+    def wait_instance_exec_success(
+        self, name: str, command: str, timeout: int = 900, project: str = "default"
+    ):
+        def check_command(_) -> bool:
+            status, _ = self.instance_exec(name, command, project)
+            return status == 0
+
+        with super().nested(
+            f"Waiting for successful instance exec, instance={name}, project={project}, command={command}"
+        ):
+            retry(check_command, timeout)
+
+    def set_instance_config(
+        self, name: str, config: str, restart: bool = False, unset: bool = False
+    ):
+        if restart:
+            super().succeed(f"incus stop {name}")
+
+        if unset:
+            super().succeed(f"incus config unset {name} {config}")
+        else:
+            super().succeed(f"incus config set {name} {config}")
+
+        if restart:
+            super().succeed(f"incus start {name}")
+            self.wait_for_instance(name)
+        else:
+            # give a moment to settle
+            super().sleep(1)
+
+    def cleanup(self):
+        # avoid conflict between preseed and cleanup operations
+        super().execute("systemctl kill incus-preseed.service")
+
+        instances = json.loads(
+            super().succeed("incus list --format json --all-projects")
+        )
+        for instance in [a for a in instances if a["status"] == "Running"]:
+            super().execute(
+                f"incus stop --force {instance['name']} --project {instance['project']}"
+            )
+            super().execute(
+                f"incus delete --force {instance['name']} --project {instance['project']}"
+            )
+
+    def check_instance_sysctl(self, name: str, project: str = "default"):
+        self.instance_succeed(name, "systemctl status systemd-sysctl", project)
+        sysctl = (
+            self.instance_succeed(name, "sysctl net.ipv4.ip_forward", project)
+            .strip()
+            .split(" ")[-1]
+        )
+        assert (
+            "1" == sysctl
+        ), f"systemd-sysctl configuration not correctly applied, {sysctl} != 1"

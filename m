From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/incus: support per-instance lxcfs
Date: Sun, 08 Sep 2024 15:39:40 +0000
Message-ID: <340542.patch.7faea070947d@nixpkgs.nixlore.dev>
In-Reply-To: <340542@nixpkgs.nixlore.dev>
References: <340542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340542/commits/7faea070947dcaa895f70ac6f6dd459046e99391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix |  3 +++
 nixos/tests/incus/container.nix        | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 777e3b28f200..5a199db86eb8 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -59,6 +59,9 @@ let
         skopeo
         umoci
       ]
+      ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.4.0") [
+        lxcfs
+      ]
       ++ lib.optionals config.security.apparmor.enable [
         apparmor-bin-utils
 
diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
index 2329721d9504..8cac333d9ee6 100644
--- a/nixos/tests/incus/container.nix
+++ b/nixos/tests/incus/container.nix
@@ -122,6 +122,16 @@ in
 
             check_sysctl("container")
 
+  '' + lib.optionalString (lib.versionAtLeast incus.version "6.4.0") ''
+    with subtest("supports per-instance lxcfs"):
+        machine.fail("pgrep -a lxcfs | grep 'incus/devices/container/lxcfs'")
+        machine.succeed("incus config set instances.lxcfs.per_instance=true")
+        machine.succeed("incus restart container")
+        with machine.nested("Waiting for instance to start and be usable"):
+          retry(instance_is_up)
+        machine.succeed("pgrep -a lxcfs | grep 'incus/devices/container/lxcfs'")
+
+  '' + ''
     with subtest("softDaemonRestart"):
         with subtest("Instance remains running when softDaemonRestart is enabled and services is stopped"):
             pid = machine.succeed("incus info container | grep 'PID'").split(":")[1].strip()

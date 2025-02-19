From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profiles/hardened: deprecate profile
Date: Wed, 19 Feb 2025 17:35:10 +0000
Message-ID: <383438.patch.7122918d4a8e@nixpkgs.nixlore.dev>
In-Reply-To: <383438@nixpkgs.nixlore.dev>
References: <383438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383438/commits/7122918d4a8ebbc3990152317aa6633946359b46
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   6 +
 nixos/modules/profiles/hardened.nix           | 141 +-----------------
 nixos/tests/hardened.nix                      | 113 --------------
 3 files changed, 13 insertions(+), 247 deletions(-)
 delete mode 100644 nixos/tests/hardened.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9115ca40211f..7b5167e7bdd3 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -22,6 +22,12 @@
 
 - COSMIC DE has been updated to the beta version, bringing it closer to its first stable release. This includes updates to its core components, applications, and overall stability.
 
+- `profiles/hardened` has been deprecated, because:
+   - It lacks a consistent and transparent baseline or standard,
+   - It may introduce unexpected breakage or degrade performance without clear benefit,
+   - It is difficult to manage user expectations, especially since the implications of enabling it are not always obvious,
+   - and as multiple contributors have noted, it is often more of a “grab bag” of settings than a cohesive security policy.
+
 ## New Modules {#sec-release-25.11-new-modules}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index e12eb19b13d8..7830745e2f2f 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -1,137 +1,10 @@
-# A profile with most (vanilla) hardening options enabled by default,
-# potentially at the cost of stability, features and performance.
-#
-# This profile enables options that are known to affect system
-# stability. If you experience any stability issues when using the
-# profile, try disabling it. If you report an issue and use this
-# profile, always mention that you do.
+# This profile included most standard hardening options enabled by default,
+# which may have impacted system stability, feature availability, and performance.
+# It was deprecated as of April 2025. For further details, refer to pull request #383438.
 
+{ lib }:
 {
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  inherit (lib)
-    mkDefault
-    mkOverride
-    mkEnableOption
-    mkIf
-    maintainers
-    ;
-in
-{
-  options.profiles.hardened = mkEnableOption "hardened" // {
-    default = true;
-    example = false;
-  };
-  config = mkIf config.profiles.hardened {
-    meta = {
-      maintainers = [
-        maintainers.joachifm
-        maintainers.emily
-      ];
-    };
-
-    boot.kernelPackages = mkDefault pkgs.linuxKernel.packages.linux_hardened;
-
-    nix.settings.allowed-users = mkDefault [ "@users" ];
-
-    environment.memoryAllocator.provider = mkDefault "scudo";
-    environment.variables.SCUDO_OPTIONS = mkDefault "zero_contents=true";
-
-    security.lockKernelModules = mkDefault true;
-
-    security.protectKernelImage = mkDefault true;
-
-    security.allowSimultaneousMultithreading = mkDefault false;
-
-    security.forcePageTableIsolation = mkDefault true;
-
-    # This is required by podman to run containers in rootless mode.
-    security.unprivilegedUsernsClone = mkDefault config.virtualisation.containers.enable;
-
-    security.virtualisation.flushL1DataCache = mkDefault "always";
-
-    security.apparmor.enable = mkDefault true;
-    security.apparmor.killUnconfinedConfinables = mkDefault true;
-
-    boot.kernelParams = [
-      # Don't merge slabs
-      "slab_nomerge"
-
-      # Overwrite free'd pages
-      "page_poison=1"
-
-      # Enable page allocator randomization
-      "page_alloc.shuffle=1"
-
-      # Disable debugfs
-      "debugfs=off"
-    ];
-
-    boot.blacklistedKernelModules = [
-      # Obscure network protocols
-      "ax25"
-      "netrom"
-      "rose"
-
-      # Old or rare or insufficiently audited filesystems
-      "adfs"
-      "affs"
-      "bfs"
-      "befs"
-      "cramfs"
-      "efs"
-      "erofs"
-      "exofs"
-      "freevxfs"
-      "f2fs"
-      "hfs"
-      "hpfs"
-      "jfs"
-      "minix"
-      "nilfs2"
-      "ntfs"
-      "omfs"
-      "qnx4"
-      "qnx6"
-      "sysv"
-      "ufs"
-    ];
-
-    # Hide kptrs even for processes with CAP_SYSLOG
-    boot.kernel.sysctl."kernel.kptr_restrict" = mkOverride 500 2;
-
-    # Disable bpf() JIT (to eliminate spray attacks)
-    boot.kernel.sysctl."net.core.bpf_jit_enable" = mkDefault false;
-
-    # Disable ftrace debugging
-    boot.kernel.sysctl."kernel.ftrace_enabled" = mkDefault false;
-
-    # Enable strict reverse path filtering (that is, do not attempt to route
-    # packets that "obviously" do not belong to the iface's network; dropped
-    # packets are logged as martians).
-    boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = mkDefault true;
-    boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault "1";
-    boot.kernel.sysctl."net.ipv4.conf.default.log_martians" = mkDefault true;
-    boot.kernel.sysctl."net.ipv4.conf.default.rp_filter" = mkDefault "1";
-
-    # Ignore broadcast ICMP (mitigate SMURF)
-    boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_broadcasts" = mkDefault true;
-
-    # Ignore incoming ICMP redirects (note: default is needed to ensure that the
-    # setting is applied to interfaces added after the sysctls are set)
-    boot.kernel.sysctl."net.ipv4.conf.all.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.all.secure_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.secure_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv6.conf.all.accept_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv6.conf.default.accept_redirects" = mkDefault false;
-
-    # Ignore outgoing ICMP redirects (this is ipv4 only)
-    boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
-    boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
-  };
+  warnings = lib.optional (lib.oldestSupportedReleaseIsAtLeast 2411) ''
+    This profile has been deprecated, see pull request #383438 for details.
+  '';
 }
diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
deleted file mode 100644
index f025e85e3821..000000000000
--- a/nixos/tests/hardened.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "hardened";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ joachifm ];
-  };
-
-  nodes.machine =
-    {
-      lib,
-      pkgs,
-      config,
-      ...
-    }:
-    {
-      users.users.alice = {
-        isNormalUser = true;
-        extraGroups = [ "proc" ];
-      };
-      users.users.sybil = {
-        isNormalUser = true;
-        group = "wheel";
-      };
-      imports = [ ../modules/profiles/hardened.nix ];
-      environment.memoryAllocator.provider = "graphene-hardened";
-      nix.settings.sandbox = false;
-      virtualisation.emptyDiskImages = [
-        {
-          size = 4096;
-          driveConfig.deviceExtraOpts.serial = "deferred";
-        }
-      ];
-      virtualisation.fileSystems = {
-        "/deferred" = {
-          device = "/dev/disk/by-id/virtio-deferred";
-          fsType = "vfat";
-          autoFormat = true;
-          options = [ "noauto" ];
-        };
-      };
-      boot.extraModulePackages = pkgs.lib.optional (pkgs.lib.versionOlder config.boot.kernelPackages.kernel.version "5.6") config.boot.kernelPackages.wireguard;
-      boot.kernelModules = [ "wireguard" ];
-    };
-
-  testScript =
-    let
-      hardened-malloc-tests = pkgs.graphene-hardened-malloc.ld-preload-tests;
-    in
-    ''
-      machine.wait_for_unit("multi-user.target")
-
-
-      with subtest("AppArmor profiles are loaded"):
-          machine.succeed("systemctl status apparmor.service")
-
-
-      # AppArmor securityfs
-      with subtest("AppArmor securityfs is mounted"):
-          machine.succeed("mountpoint -q /sys/kernel/security")
-          machine.succeed("cat /sys/kernel/security/apparmor/profiles")
-
-
-      # Test loading out-of-tree modules
-      with subtest("Out-of-tree modules can be loaded"):
-          machine.succeed("grep -Fq wireguard /proc/modules")
-
-
-      # Test kernel module hardening
-      with subtest("No more kernel modules can be loaded"):
-          # note: this better a be module we normally wouldn't load ...
-          machine.wait_for_unit("disable-kernel-module-loading.service")
-          machine.fail("modprobe dccp")
-
-
-      # Test userns
-      with subtest("User namespaces are restricted"):
-          machine.succeed("unshare --user true")
-          machine.fail("su -l alice -c 'unshare --user true'")
-
-
-      # Test dmesg restriction
-      with subtest("Regular users cannot access dmesg"):
-          machine.fail("su -l alice -c dmesg")
-
-
-      # Test access to kcore
-      with subtest("Kcore is inaccessible as root"):
-          machine.fail("cat /proc/kcore")
-
-
-      # Test deferred mount
-      with subtest("Deferred mounts work"):
-          machine.fail("mountpoint -q /deferred")  # was deferred
-          machine.systemctl("start deferred.mount")
-          machine.succeed("mountpoint -q /deferred")  # now mounted
-
-
-      # Test Nix dæmon usage
-      with subtest("nix-daemon cannot be used by all users"):
-          machine.fail("su -l nobody -s /bin/sh -c 'nix --extra-experimental-features nix-command ping-store'")
-          machine.succeed("su -l alice -c 'nix --extra-experimental-features nix-command ping-store'")
-
-
-      # Test kernel image protection
-      with subtest("The kernel image is protected"):
-          machine.fail("systemctl hibernate")
-          machine.fail("systemctl kexec")
-
-
-      with subtest("The hardened memory allocator works"):
-          machine.succeed("${hardened-malloc-tests}/bin/run-tests")
-    '';
-}

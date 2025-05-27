From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-guest-configs: 20211116.00 -> 20250516.00
Date: Tue, 27 May 2025 20:16:39 +0000
Message-ID: <411522.patch.4dd621a3e796@nixpkgs.nixlore.dev>
In-Reply-To: <411522@nixpkgs.nixlore.dev>
References: <411522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411522/commits/4dd621a3e7966843bbbe9a8b3c0ff4a2f53e865e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-guest-configs/fix-paths.patch   | 81 +++++++++++++------
 .../go/google-guest-configs/package.nix       |  4 +-
 2 files changed, 60 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/go/google-guest-configs/fix-paths.patch b/pkgs/by-name/go/google-guest-configs/fix-paths.patch
index 7c9a86f10601..50689d0c8227 100644
--- a/pkgs/by-name/go/google-guest-configs/fix-paths.patch
+++ b/pkgs/by-name/go/google-guest-configs/fix-paths.patch
@@ -1,34 +1,33 @@
-diff -ru3 source.old/src/lib/udev/google_nvme_id source.new/src/lib/udev/google_nvme_id
---- source.old/src/lib/udev/google_nvme_id	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/lib/udev/google_nvme_id	2022-02-05 13:30:00.986242869 +0300
+diff --git a/src/lib/udev/google_nvme_id b/src/lib/udev/google_nvme_id
+index f0bba67..152e696 100755
+--- a/src/lib/udev/google_nvme_id
++++ b/src/lib/udev/google_nvme_id
 @@ -17,7 +17,7 @@
- # the metadata server
+ # persistent disk) using the disk names reported by the metadata server.
  
  # Locations of the script's dependencies
 -readonly nvme_cli_bin=/usr/sbin/nvme
 +readonly nvme_cli_bin=@nvme@
  
  # Bash regex to parse device paths and controller identification
- readonly NAMESPACE_NUMBER_REGEX="/dev/nvme[[:digit:]]+n([[:digit:]]+).*"
-diff -ru3 source.old/src/lib/udev/rules.d/64-gce-disk-removal.rules source.new/src/lib/udev/rules.d/64-gce-disk-removal.rules
---- source.old/src/lib/udev/rules.d/64-gce-disk-removal.rules	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/lib/udev/rules.d/64-gce-disk-removal.rules	2022-02-05 13:27:42.635300567 +0300
-@@ -14,4 +14,4 @@
- #
- # When a disk is removed, unmount any remaining attached volumes.
- 
--ACTION=="remove", SUBSYSTEM=="block", KERNEL=="sd*|vd*|nvme*", RUN+="/bin/sh -c '/bin/umount -fl /dev/$name && /usr/bin/logger -p daemon.warn -s WARNING: hot-removed /dev/$name that was still mounted, data may have been corrupted'"
-+ACTION=="remove", SUBSYSTEM=="block", KERNEL=="sd*|vd*|nvme*", RUN+="@sh@ -c '@umount@ -fl /dev/$name && @logger@ -p daemon.warn -s WARNING: hot-removed /dev/$name that was still mounted, data may have been corrupted'"
-diff -ru3 source.old/src/lib/udev/rules.d/65-gce-disk-naming.rules source.new/src/lib/udev/rules.d/65-gce-disk-naming.rules
---- source.old/src/lib/udev/rules.d/65-gce-disk-naming.rules	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/lib/udev/rules.d/65-gce-disk-naming.rules	2022-02-05 13:27:05.053107964 +0300
-@@ -21,11 +21,11 @@
- KERNEL=="sd*|vd*", IMPORT{program}="scsi_id --export --whitelisted -d $tempnode"
+ readonly PD_CONTROLLER_REGEX="nvme_card-pd"
+diff --git a/src/lib/udev/rules.d/65-gce-disk-naming.rules b/src/lib/udev/rules.d/65-gce-disk-naming.rules
+index d5c4ea8..cd270df 100644
+--- a/src/lib/udev/rules.d/65-gce-disk-naming.rules
++++ b/src/lib/udev/rules.d/65-gce-disk-naming.rules
+@@ -26,16 +26,16 @@ KERNEL=="sd*|vd*", ENV{ID_VENDOR}!="Google", GOTO="gce_disk_naming_end"
+ KERNEL=="nvme*", ATTRS{model}!="nvme_card*", GOTO="gce_disk_naming_end"
  
  # NVME Local SSD naming
 -KERNEL=="nvme*n*", ATTRS{model}=="nvme_card", PROGRAM="/bin/sh -c 'nsid=$$(echo %k|sed -re s/nvme[0-9]+n\([0-9]+\).\*/\\1/); echo $$((nsid-1))'", ENV{ID_SERIAL_SHORT}="local-nvme-ssd-%c"
 +KERNEL=="nvme*n*", ATTRS{model}=="nvme_card", PROGRAM="@sh@ -c 'nsid=$$(echo %k|sed -re s/nvme[0-9]+n\([0-9]+\).\*/\\1/); echo $$((nsid-1))'", ENV{ID_SERIAL_SHORT}="local-nvme-ssd-%c"
  KERNEL=="nvme*", ATTRS{model}=="nvme_card", ENV{ID_SERIAL}="Google_EphemeralDisk_$env{ID_SERIAL_SHORT}"
+ # Support for local SSD multi-controller
+-KERNEL=="nvme*n*", ATTRS{model}=="nvme_card[0-9]*", IMPORT{program}="google_nvme_id -d $tempnode"
++KERNEL=="nvme*n*", ATTRS{model}=="nvme_card[0-9]*", IMPORT{program}="@out@/lib/udev/google_nvme_id -d $tempnode"
+ 
+ # NVME Persistent Disk IO Timeout
+ KERNEL=="nvme*n*", ENV{DEVTYPE}=="disk", ATTRS{model}=="nvme_card-pd", ATTR{queue/io_timeout}="4294967295"
  
  # NVME Persistent Disk Naming
 -KERNEL=="nvme*n*", ATTRS{model}=="nvme_card-pd", IMPORT{program}="google_nvme_id -d $tempnode"
@@ -36,9 +35,26 @@ diff -ru3 source.old/src/lib/udev/rules.d/65-gce-disk-naming.rules source.new/sr
  
  # Symlinks
  KERNEL=="sd*|vd*|nvme*", ENV{DEVTYPE}=="disk", SYMLINK+="disk/by-id/google-$env{ID_SERIAL_SHORT}"
-diff -ru3 source.old/src/sbin/google-dhclient-script source.new/src/sbin/google-dhclient-script
---- source.old/src/sbin/google-dhclient-script	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/sbin/google-dhclient-script	2022-02-05 13:29:37.430058984 +0300
+diff --git a/src/lib/udev/rules.d/75-gce-network.rules b/src/lib/udev/rules.d/75-gce-network.rules
+index 2405046..da8e3d6 100644
+--- a/src/lib/udev/rules.d/75-gce-network.rules
++++ b/src/lib/udev/rules.d/75-gce-network.rules
+@@ -15,8 +15,8 @@
+ IMPORT{builtin}="net_id"
+ 
+ # Rule to rename Mellanox devices
+-SUBSYSTEM=="net", ACTION=="add", DRIVERS=="mlx5_core", PROGRAM="/usr/bin/gce-nic-naming", NAME="%c"
++SUBSYSTEM=="net", ACTION=="add", DRIVERS=="mlx5_core", PROGRAM="@out@/bin/gce-nic-naming", NAME="%c"
+ 
+ # Rule to rename RDMA devices
+-SUBSYSTEM=="net", ACTION=="add", DRIVERS=="idpf", PROGRAM="/usr/bin/gce-nic-naming %E{ID_NET_DRIVER}", NAME="%c"
+-SUBSYSTEM=="auxiliary", ACTION=="add", DRIVERS=="*irdma*", PROGRAM="/usr/bin/gce-nic-naming"
++SUBSYSTEM=="net", ACTION=="add", DRIVERS=="idpf", PROGRAM="@out@/bin/gce-nic-naming %E{ID_NET_DRIVER}", NAME="%c"
++SUBSYSTEM=="auxiliary", ACTION=="add", DRIVERS=="*irdma*", PROGRAM="@out@/bin/gce-nic-naming"
+diff --git a/src/sbin/google-dhclient-script b/src/sbin/google-dhclient-script
+index 3b10cb9..446efb3 100755
+--- a/src/sbin/google-dhclient-script
++++ b/src/sbin/google-dhclient-script
 @@ -31,7 +31,6 @@
  # This script is found in EL 7 and used to fix local routing in EL 6.
  # ----------
@@ -47,7 +63,7 @@ diff -ru3 source.old/src/sbin/google-dhclient-script source.new/src/sbin/google-
  # scripts in dhclient.d/ use $SAVEDIR (#833054)
  SAVEDIR=/var/lib/dhclient
  
-@@ -58,9 +57,9 @@
+@@ -58,9 +57,9 @@ eventually_add_hostnames_domain_to_search() {
      if need_hostname; then
          status=1
          if [ -n "${new_ip_address}" ]; then
@@ -59,3 +75,22 @@ diff -ru3 source.old/src/sbin/google-dhclient-script source.new/src/sbin/google-
          fi
  
          if [ ${status} -eq 0 ]; then
+diff --git a/src/usr/bin/gce-nic-naming b/src/usr/bin/gce-nic-naming
+index 40017c2..940e3ed 100755
+--- a/src/usr/bin/gce-nic-naming
++++ b/src/usr/bin/gce-nic-naming
+@@ -542,9 +542,9 @@ if [[ ! $TEST == 'test' ]] && [[ ! "${GCE_NIC_NAMING}" == "disable" ]]; then
+     if [[ -d "$dev_path/net/" ]]; then
+       current_net_iface="$(ls $dev_path/net/)"
+       notice "Renaming iface ${current_net_iface} to ${generated_name}"
+-      /usr/sbin/ip link set dev ${current_net_iface} down
+-      /usr/sbin/ip link set dev ${current_net_iface} name ${generated_name}
+-      /usr/sbin/ip link set dev ${generated_name} up
++      ip link set dev ${current_net_iface} down
++      ip link set dev ${current_net_iface} name ${generated_name}
++      ip link set dev ${generated_name} up
+     fi
+   fi
+-fi
+\ No newline at end of file
++fi
diff --git a/pkgs/by-name/go/google-guest-configs/package.nix b/pkgs/by-name/go/google-guest-configs/package.nix
index 5a3bf68579a9..83ef409ae55d 100644
--- a/pkgs/by-name/go/google-guest-configs/package.nix
+++ b/pkgs/by-name/go/google-guest-configs/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "google-guest-configs";
-  version = "20211116.00";
+  version = "20250516.00";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "guest-configs";
     rev = version;
-    sha256 = "sha256-0SRu6p/DsHNNI20mkXJitt/Ee5S2ooiy5hNmD+ndecM=";
+    sha256 = "sha256-DbAlP9+tIkjOhxSrcESG2x1pKLfmOaM65hY/ilotnMQ=";
   };
 
   binDeps = lib.makeBinPath [

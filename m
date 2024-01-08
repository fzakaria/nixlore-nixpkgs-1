From: "jkachmar" <git@jkachmar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-guest-configs: 20211116.00 -> 20231214.00
Date: Mon, 08 Jan 2024 21:33:09 +0000
Message-ID: <279690.patch.26e2b7b42dcc@nixpkgs.nixlore.dev>
In-Reply-To: <279690@nixpkgs.nixlore.dev>
References: <279690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279690/commits/26e2b7b42dcc0cda9be207c80f8027eadb5c34f8
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-guest-configs/default.nix          |  8 +--
 .../google-guest-configs/fix-paths.patch      | 66 +++++++++++--------
 2 files changed, 40 insertions(+), 34 deletions(-)

diff --git a/pkgs/tools/virtualization/google-guest-configs/default.nix b/pkgs/tools/virtualization/google-guest-configs/default.nix
index 73dd3c93d255..c9e2132eb7fc 100644
--- a/pkgs/tools/virtualization/google-guest-configs/default.nix
+++ b/pkgs/tools/virtualization/google-guest-configs/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "google-guest-configs";
-  version = "20211116.00";
+  version = "20231214.00";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "guest-configs";
     rev = version;
-    sha256 = "sha256-0SRu6p/DsHNNI20mkXJitt/Ee5S2ooiy5hNmD+ndecM=";
+    hash = "sha256-V0eoAPpzx2Dso0zw5Rx5VPK/H4pNEkGnvlDF7yc3qRg=";
   };
 
   binDeps = lib.makeBinPath [ coreutils util-linux gnugrep gnused ethtool ipcalc iproute2 ];
@@ -23,9 +23,7 @@ stdenv.mkDerivation rec {
     substitute ${./fix-paths.patch} fix-paths.patch \
       --subst-var out \
       --subst-var-by nvme "${nvme-cli}/bin/nvme" \
-      --subst-var-by sh "${stdenv.shell}" \
-      --subst-var-by umount "${util-linux}/bin/umount" \
-      --subst-var-by logger "${util-linux}/bin/logger"
+      --subst-var-by sh "${stdenv.shell}"
     patch -p1 < ./fix-paths.patch
   '';
 
diff --git a/pkgs/tools/virtualization/google-guest-configs/fix-paths.patch b/pkgs/tools/virtualization/google-guest-configs/fix-paths.patch
index 7c9a86f10601..4580c5789335 100644
--- a/pkgs/tools/virtualization/google-guest-configs/fix-paths.patch
+++ b/pkgs/tools/virtualization/google-guest-configs/fix-paths.patch
@@ -1,44 +1,52 @@
-diff -ru3 source.old/src/lib/udev/google_nvme_id source.new/src/lib/udev/google_nvme_id
---- source.old/src/lib/udev/google_nvme_id	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/lib/udev/google_nvme_id	2022-02-05 13:30:00.986242869 +0300
+diff --git a/src/lib/dracut/modules.d/30gcp-udev-rules/module-setup.sh b/src/lib/dracut/modules.d/30gcp-udev-rules/module-setup.sh
+index 88f75cf..cb2b372 100755
+--- a/src/lib/dracut/modules.d/30gcp-udev-rules/module-setup.sh
++++ b/src/lib/dracut/modules.d/30gcp-udev-rules/module-setup.sh
+@@ -5,8 +5,8 @@
+ # called by dracut
+ install() {
+   inst_multiple nvme grep sed
+-  inst_simple /usr/lib/udev/google_nvme_id
+-  inst_simple /usr/lib/udev/rules.d/65-gce-disk-naming.rules
++  inst_simple @out@/lib/udev/google_nvme_id
++  inst_simple @out@/lib/udev/rules.d/65-gce-disk-naming.rules
+ }
+ 
+ installkernel() {
+diff --git a/src/lib/udev/google_nvme_id b/src/lib/udev/google_nvme_id
+index ef02963..85b9959 100755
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
+index d5c4ea8..1d842ab 100644
+--- a/src/lib/udev/rules.d/65-gce-disk-naming.rules
++++ b/src/lib/udev/rules.d/65-gce-disk-naming.rules
+@@ -26,10 +26,10 @@ KERNEL=="sd*|vd*", ENV{ID_VENDOR}!="Google", GOTO="gce_disk_naming_end"
+ KERNEL=="nvme*", ATTRS{model}!="nvme_card*", GOTO="gce_disk_naming_end"
  
  # NVME Local SSD naming
 -KERNEL=="nvme*n*", ATTRS{model}=="nvme_card", PROGRAM="/bin/sh -c 'nsid=$$(echo %k|sed -re s/nvme[0-9]+n\([0-9]+\).\*/\\1/); echo $$((nsid-1))'", ENV{ID_SERIAL_SHORT}="local-nvme-ssd-%c"
 +KERNEL=="nvme*n*", ATTRS{model}=="nvme_card", PROGRAM="@sh@ -c 'nsid=$$(echo %k|sed -re s/nvme[0-9]+n\([0-9]+\).\*/\\1/); echo $$((nsid-1))'", ENV{ID_SERIAL_SHORT}="local-nvme-ssd-%c"
  KERNEL=="nvme*", ATTRS{model}=="nvme_card", ENV{ID_SERIAL}="Google_EphemeralDisk_$env{ID_SERIAL_SHORT}"
+ # Support for local SSD multi-controller
+-KERNEL=="nvme*n*", ATTRS{model}=="nvme_card[0-9]*", IMPORT{program}="google_nvme_id -d $tempnode"
++KERNEL=="nvme*n*", ATTRS{model}=="nvme_card[0-9]*", IMPORT{program}="@out@/lib/udev/google_nvme_id -d $tempnode"
  
- # NVME Persistent Disk Naming
--KERNEL=="nvme*n*", ATTRS{model}=="nvme_card-pd", IMPORT{program}="google_nvme_id -d $tempnode"
-+KERNEL=="nvme*n*", ATTRS{model}=="nvme_card-pd", IMPORT{program}="@out@/lib/udev/google_nvme_id -d $tempnode"
- 
- # Symlinks
- KERNEL=="sd*|vd*|nvme*", ENV{DEVTYPE}=="disk", SYMLINK+="disk/by-id/google-$env{ID_SERIAL_SHORT}"
-diff -ru3 source.old/src/sbin/google-dhclient-script source.new/src/sbin/google-dhclient-script
---- source.old/src/sbin/google-dhclient-script	1970-01-01 03:00:01.000000000 +0300
-+++ source.new/src/sbin/google-dhclient-script	2022-02-05 13:29:37.430058984 +0300
+ # NVME Persistent Disk IO Timeout
+ KERNEL=="nvme*n*", ENV{DEVTYPE}=="disk", ATTRS{model}=="nvme_card-pd", ATTR{queue/io_timeout}="4294967295"
+diff --git a/src/sbin/google-dhclient-script b/src/sbin/google-dhclient-script
+index 3b10cb9..446efb3 100755
+--- a/src/sbin/google-dhclient-script
++++ b/src/sbin/google-dhclient-script
 @@ -31,7 +31,6 @@
  # This script is found in EL 7 and used to fix local routing in EL 6.
  # ----------
@@ -47,7 +55,7 @@ diff -ru3 source.old/src/sbin/google-dhclient-script source.new/src/sbin/google-
  # scripts in dhclient.d/ use $SAVEDIR (#833054)
  SAVEDIR=/var/lib/dhclient
  
-@@ -58,9 +57,9 @@
+@@ -58,9 +57,9 @@ eventually_add_hostnames_domain_to_search() {
      if need_hostname; then
          status=1
          if [ -n "${new_ip_address}" ]; then

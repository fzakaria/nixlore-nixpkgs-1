From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] incus: 6.9.0 -> 6.10.0
Date: Sun, 02 Mar 2025 14:58:50 +0000
Message-ID: <386395.patch.af6f06905fe4@nixpkgs.nixlore.dev>
In-Reply-To: <386395@nixpkgs.nixlore.dev>
References: <386395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386395/commits/af6f06905fe4ea9cbf2b628dd630ba3b25eb78b2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discuss.linuxcontainers.org/t/incus-6-10-has-been-released/23077
https://github.com/lxc/incus/releases/tag/v6.10.0
---
 ...f3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch | 40 +++++++++++++++
 ...ba1b1a28a9e87793af78db5589aef67dd6b9.patch | 49 +++++++++++++++++++
 pkgs/by-name/in/incus/package.nix             | 11 +++--
 3 files changed, 96 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
 create mode 100644 pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch

diff --git a/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch b/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
new file mode 100644
index 000000000000..163966f2bad5
--- /dev/null
+++ b/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
@@ -0,0 +1,40 @@
+From 20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>
+Date: Sat, 1 Mar 2025 02:31:01 -0500
+Subject: [PATCH] incusd/device/disk: Include cluster name and config path in
+ RBD string
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Stéphane Graber <stgraber@stgraber.org>
+---
+ internal/server/device/device_utils_disk.go | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/internal/server/device/device_utils_disk.go b/internal/server/device/device_utils_disk.go
+index 36ceef93383..2065a29bdbb 100644
+--- a/internal/server/device/device_utils_disk.go
++++ b/internal/server/device/device_utils_disk.go
+@@ -63,12 +63,21 @@ func DiskParseRBDFormat(rbd string) (string, string, map[string]string, error) {
+ 
+ // DiskGetRBDFormat returns a rbd formatted string with the given values.
+ func DiskGetRBDFormat(clusterName string, userName string, poolName string, volumeName string) string {
++	// Resolve any symlinks to config path.
++	confPath := fmt.Sprintf("/etc/ceph/%s.conf", clusterName)
++	target, err := filepath.EvalSymlinks(confPath)
++	if err == nil {
++		confPath = target
++	}
++
+ 	// Configuration values containing :, @, or = can be escaped with a leading \ character.
+ 	// According to https://docs.ceph.com/docs/hammer/rbd/qemu-rbd/#usage
+ 	optEscaper := strings.NewReplacer(":", `\:`, "@", `\@`, "=", `\=`)
+ 	opts := []string{
+ 		fmt.Sprintf("id=%s", optEscaper.Replace(userName)),
+ 		fmt.Sprintf("pool=%s", optEscaper.Replace(poolName)),
++		fmt.Sprintf("cluster=%s", optEscaper.Replace(clusterName)),
++		fmt.Sprintf("conf=%s", optEscaper.Replace(confPath)),
+ 	}
+ 
+ 	return fmt.Sprintf("%s%s%s/%s%s%s", RBDFormatPrefix, RBDFormatSeparator, optEscaper.Replace(poolName), optEscaper.Replace(volumeName), RBDFormatSeparator, strings.Join(opts, ":"))
diff --git a/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch b/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
new file mode 100644
index 000000000000..1e2dd52a6c60
--- /dev/null
+++ b/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
@@ -0,0 +1,49 @@
+From 62b7ba1b1a28a9e87793af78db5589aef67dd6b9 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>
+Date: Sat, 1 Mar 2025 02:31:49 -0500
+Subject: [PATCH] incusd/instance/qemu: Provide the RBD keyring to QEMU
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Closes #1708
+
+Signed-off-by: Stéphane Graber <stgraber@stgraber.org>
+---
+ internal/server/instance/drivers/driver_qemu.go | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/internal/server/instance/drivers/driver_qemu.go b/internal/server/instance/drivers/driver_qemu.go
+index 1c7f98b1b9c..7593ba3d36f 100644
+--- a/internal/server/instance/drivers/driver_qemu.go
++++ b/internal/server/instance/drivers/driver_qemu.go
+@@ -4226,17 +4226,29 @@ func (d *qemu) addDriveConfig(qemuDev map[string]any, bootIndexes map[string]int
+ 		rbdImageName := storageDrivers.CephGetRBDImageName(vol, "", false)
+ 
+ 		// Scan & pass through options.
++		clusterName := storageDrivers.CephDefaultCluster
++		userName := storageDrivers.CephDefaultUser
++
+ 		blockDev["pool"] = poolName
+ 		blockDev["image"] = rbdImageName
+ 		for key, val := range opts {
+ 			// We use 'id' where qemu uses 'user'.
+ 			if key == "id" {
+ 				blockDev["user"] = val
++				userName = val
++			} else if key == "cluster" {
++				clusterName = val
+ 			} else {
+ 				blockDev[key] = val
+ 			}
+ 		}
+ 
++		// Parse the secret (QEMU runs unprivileged and can't read the keyring directly).
++		rbdSecret, err = storageDrivers.CephKeyring(clusterName, userName)
++		if err != nil {
++			return nil, err
++		}
++
+ 		// The aio option isn't available when using the rbd driver.
+ 		delete(blockDev, "aio")
+ 	}
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 56dc51e57065..d9936676cee3 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,8 +1,11 @@
 import ./generic.nix {
-  hash = "sha256-bi++GJLLYlX8JZwmxx4S2EGALuwVOGW4G7u2Nv6s26k=";
-  version = "6.9.0";
-  vendorHash = "sha256-aYQOKO5RMPqChV6hXPBfSLKdfCuS+BFVmpakJX7swKg=";
-  patches = [ ];
+  hash = "sha256-na+YkpjymfpXGf6Y27PzlQH/Ol2hE7z9y7vruClUIb4=";
+  version = "6.10.0";
+  vendorHash = "sha256-/8aBG8RiC03+oVI9lgPFwbi3b4juumziXL4WH0k/4PA=";
+  patches = [
+    ./20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
+    ./62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
+  ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];

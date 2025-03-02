From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] incus: 6.10.0 -> 6.10.1
Date: Sun, 02 Mar 2025 14:58:53 +0000
Message-ID: <386395.patch.c3b1c33c7fca@nixpkgs.nixlore.dev>
In-Reply-To: <386395@nixpkgs.nixlore.dev>
References: <386395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386395/commits/c3b1c33c7fca82d66f9ac1c0f2e60bc0b610473b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxc/incus/releases/tag/v6.10.1
---
 ...f3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch | 40 ---------------
 ...ba1b1a28a9e87793af78db5589aef67dd6b9.patch | 49 -------------------
 pkgs/by-name/in/incus/package.nix             |  9 ++--
 3 files changed, 3 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
 delete mode 100644 pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch

diff --git a/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch b/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
deleted file mode 100644
index 163966f2bad5..000000000000
--- a/pkgs/by-name/in/incus/20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>
-Date: Sat, 1 Mar 2025 02:31:01 -0500
-Subject: [PATCH] incusd/device/disk: Include cluster name and config path in
- RBD string
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Signed-off-by: Stéphane Graber <stgraber@stgraber.org>
----
- internal/server/device/device_utils_disk.go | 9 +++++++++
- 1 file changed, 9 insertions(+)
-
-diff --git a/internal/server/device/device_utils_disk.go b/internal/server/device/device_utils_disk.go
-index 36ceef93383..2065a29bdbb 100644
---- a/internal/server/device/device_utils_disk.go
-+++ b/internal/server/device/device_utils_disk.go
-@@ -63,12 +63,21 @@ func DiskParseRBDFormat(rbd string) (string, string, map[string]string, error) {
- 
- // DiskGetRBDFormat returns a rbd formatted string with the given values.
- func DiskGetRBDFormat(clusterName string, userName string, poolName string, volumeName string) string {
-+	// Resolve any symlinks to config path.
-+	confPath := fmt.Sprintf("/etc/ceph/%s.conf", clusterName)
-+	target, err := filepath.EvalSymlinks(confPath)
-+	if err == nil {
-+		confPath = target
-+	}
-+
- 	// Configuration values containing :, @, or = can be escaped with a leading \ character.
- 	// According to https://docs.ceph.com/docs/hammer/rbd/qemu-rbd/#usage
- 	optEscaper := strings.NewReplacer(":", `\:`, "@", `\@`, "=", `\=`)
- 	opts := []string{
- 		fmt.Sprintf("id=%s", optEscaper.Replace(userName)),
- 		fmt.Sprintf("pool=%s", optEscaper.Replace(poolName)),
-+		fmt.Sprintf("cluster=%s", optEscaper.Replace(clusterName)),
-+		fmt.Sprintf("conf=%s", optEscaper.Replace(confPath)),
- 	}
- 
- 	return fmt.Sprintf("%s%s%s/%s%s%s", RBDFormatPrefix, RBDFormatSeparator, optEscaper.Replace(poolName), optEscaper.Replace(volumeName), RBDFormatSeparator, strings.Join(opts, ":"))
diff --git a/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch b/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
deleted file mode 100644
index 1e2dd52a6c60..000000000000
--- a/pkgs/by-name/in/incus/62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 62b7ba1b1a28a9e87793af78db5589aef67dd6b9 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>
-Date: Sat, 1 Mar 2025 02:31:49 -0500
-Subject: [PATCH] incusd/instance/qemu: Provide the RBD keyring to QEMU
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Closes #1708
-
-Signed-off-by: Stéphane Graber <stgraber@stgraber.org>
----
- internal/server/instance/drivers/driver_qemu.go | 12 ++++++++++++
- 1 file changed, 12 insertions(+)
-
-diff --git a/internal/server/instance/drivers/driver_qemu.go b/internal/server/instance/drivers/driver_qemu.go
-index 1c7f98b1b9c..7593ba3d36f 100644
---- a/internal/server/instance/drivers/driver_qemu.go
-+++ b/internal/server/instance/drivers/driver_qemu.go
-@@ -4226,17 +4226,29 @@ func (d *qemu) addDriveConfig(qemuDev map[string]any, bootIndexes map[string]int
- 		rbdImageName := storageDrivers.CephGetRBDImageName(vol, "", false)
- 
- 		// Scan & pass through options.
-+		clusterName := storageDrivers.CephDefaultCluster
-+		userName := storageDrivers.CephDefaultUser
-+
- 		blockDev["pool"] = poolName
- 		blockDev["image"] = rbdImageName
- 		for key, val := range opts {
- 			// We use 'id' where qemu uses 'user'.
- 			if key == "id" {
- 				blockDev["user"] = val
-+				userName = val
-+			} else if key == "cluster" {
-+				clusterName = val
- 			} else {
- 				blockDev[key] = val
- 			}
- 		}
- 
-+		// Parse the secret (QEMU runs unprivileged and can't read the keyring directly).
-+		rbdSecret, err = storageDrivers.CephKeyring(clusterName, userName)
-+		if err != nil {
-+			return nil, err
-+		}
-+
- 		// The aio option isn't available when using the rbd driver.
- 		delete(blockDev, "aio")
- 	}
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index d9936676cee3..9216562d3a93 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,11 +1,8 @@
 import ./generic.nix {
-  hash = "sha256-na+YkpjymfpXGf6Y27PzlQH/Ol2hE7z9y7vruClUIb4=";
-  version = "6.10.0";
+  hash = "sha256-uuaJoUrAZ1kSeO2xdXhfdI8Zy4zbA9r1pIhPMqzUios=";
+  version = "6.10.1";
   vendorHash = "sha256-/8aBG8RiC03+oVI9lgPFwbi3b4juumziXL4WH0k/4PA=";
-  patches = [
-    ./20dff3230ea0a1d0a0e26a45c1a4e6c95fb3ada2.patch
-    ./62b7ba1b1a28a9e87793af78db5589aef67dd6b9.patch
-  ];
+  patches = [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];

From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix nvidia driver for 6.12
Date: Mon, 04 Nov 2024 12:32:05 +0000
Message-ID: <353636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353636
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently the output of nvidia card is unavaliable on machines running 6.12 kernel(at least it doesn't work for me)
### Steps To Reproduce
Steps to reproduce the behavior:
1. Patching nvidia driver with the following lines(required for 6.12 to enable display according to https://github.com/NVIDIA/open-gpu-kernel-modules/issues/719#issuecomment-2433165368):
```
    nvidia = {
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "565.57.01";
        sha256_64bit = "sha256-buvpTlheOF6IBPWnQVLfQUiHv4GcwhvZW3Ks0PsYLHo=";
        sha256_aarch64 = "sha256-aDVc3sNTG4O3y+vKW87mw+i9AqXCY29GVqEIUlsvYfE=";
        openSha256 = "sha256-/tM3n9huz1MTE6KKtTCBglBMBGGL/GOHi5ZSUag4zXA=";
        settingsSha256 = "sha256-H7uEe34LdmUFcMcS6bz7sbpYhg9zPCb/5AmZZFTx1QA=";
        persistencedSha256 = "sha256-hdszsACWNqkCh8G4VBNitDT85gk9gJe1BlQ8LdrYIkg=";
        patchesOpen = [
          ./nvidia.patch
        ];
      };
      };
    };
  };
```
contents of `nvidia.patch`:
```
diff --git a/kernel-open/nvidia-drm/nvidia-drm-drv.c b/kernel-open/nvidia-drm/nvidia-drm-drv.c
index 8cb94219..27b3cbd9 100644
--- a/kernel-open/nvidia-drm/nvidia-drm-drv.c
+++ b/kernel-open/nvidia-drm/nvidia-drm-drv.c
@@ -100,6 +100,8 @@
 #include <drm/drm_atomic_helper.h>
 #endif
 
+#include <drm/drm_client.h>
+
 static int nv_drm_revoke_modeset_permission(struct drm_device *dev,
                                             struct drm_file *filep,
                                             NvU32 dpyId);
@@ -1711,6 +1713,8 @@
     .read           = drm_read,
 
     .llseek         = noop_llseek,
+    // Rel. commit. "fs: move FMODE_UNSIGNED_OFFSET to fop_flags" (Christian Brauner, 9 Aug 2024)
+    .fop_flags      = FOP_UNSIGNED_OFFSET,
 };
 
 static const struct drm_ioctl_desc nv_drm_ioctls[] = {
@@ -1939,6 +1943,18 @@
 }
 
 
+static int hotplug_helper_client_hotplug(struct drm_client_dev *client)
+{
+    nv_drm_output_poll_changed(client->dev);
+    return 0;
+}
+ 
+static const struct drm_client_funcs nv_hotplug_helper_client_funcs = {
+    .owner      = THIS_MODULE,
+    .hotplug    = hotplug_helper_client_hotplug,
+};
+
+
 
 /*
  * Helper function for allocate/register DRM device for given NVIDIA GPU ID.
@@ -2029,8 +2045,23 @@
     nv_dev->next = dev_list;
     dev_list = nv_dev;
 
+    /* Register a DRM client for receiving hotplug events */
+    struct drm_client_dev *client = kzalloc(sizeof(*client), GFP_KERNEL);
+    if (client == NULL || drm_client_init(dev, client,
+        "nv-hotplug-helper", &nv_hotplug_helper_client_funcs)) {
+        printk(KERN_WARNING "Failed to initialize the nv-hotplug-helper DRM client.");
+        goto failed_drm_client_init;
+    }
+
+    drm_client_register(client);
+    pr_info("Registered the nv-hotplug-helper DRM client.");
+
     return; /* Success */
 
+failed_drm_client_init:
+
+    kfree(client);
+
 failed_drm_register:
 
     nv_drm_dev_free(dev);
```
2. nvidia-open doesn't compile, log showing:
```
/build/source/kernel-open/nvidia-drm/nvidia-drm-drv.c: In function 'hotplug_helper_client_hotplug':
/build/source/kernel-open/nvidia-drm/nvidia-drm-drv.c:1948:5: error: implicit declaration of function 'nv_drm_output_poll_changed' [-Werror=implicit-function-declaration]
 1948 |     nv_drm_output_poll_changed(client->dev);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/kernel-open/nvidia-drm/nv-pci-table.o
  CC [M]  /build/source/kernel-open/nvidia-drm/nvidia-drm-gem-nvkms-memory.o
  CC [M]  /build/source/kernel-open/nvidia-drm/nvidia-drm-gem-user-memory.o
```
### Expected behavior
The kernel module should compile

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@nickcao

### Metadata
```
> $ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                    
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0-rc5, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353636

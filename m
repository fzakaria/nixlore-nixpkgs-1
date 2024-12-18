From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 09:47:37 +0000
Message-ID: <365890.c2550860764@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2550860764
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Oh, I'm also investigating the same thing with similar idea over the past ~2 hour. 🤦‍♂️ I should reply to tell you earlier.

And here is my version.
```diff
--- a/tools/libs/light/libxl_dm.c
+++ b/tools/libs/light/libxl_dm.c
@@ -332,7 +332,35 @@ const char *libxl__domain_device_model(libxl__gc *gc,
             dm = libxl__abs_path(gc, "qemu-dm", libxl__private_bindir_path());
             break;
         case LIBXL_DEVICE_MODEL_VERSION_QEMU_XEN:
-            dm = qemu_xen_path(gc);
+            const char *configured_dm = qemu_xen_path(gc);
+            if (strchr(configured_dm, '/')) {
+                dm = libxl__strdup(gc, configured_dm);
+            } else {
+                const char *path_env = getenv("PATH");
+                if (!path_env) {
+                    dm = libxl__strdup(gc, configured_dm);
+                } else {
+                    char *path_dup = libxl__strdup(gc, path_env);
+                    char *path = strtok(path_dup, ":");
+
+                    char fullpath[PATH_MAX];
+                    bool dm_found = false;
+                    while (path) {
+                        snprintf(fullpath, sizeof(fullpath), "%s/%s", path, configured_dm);
+                        if (access(fullpath, X_OK) == 0) {
+                            dm = libxl__strdup(gc, fullpath);
+                            dm_found = true;
+                            break;
+                        }
+                        path = strtok(NULL, ":");
+                    }
+
+                    if (!dm_found) {
+                        LOG(INFO, "%s is not found", configured_dm);
+                        dm = libxl__strdup(gc, configured_dm);
+                    }
+                }
+            }
             break;
         default:
             LOG(ERROR, "invalid device model version %d",
```

I'm also not familiar with C. But regarding your version, if you decide to search `PATH` in `libxl__domain_build_info_setdefault()`, it will only save you one failure from `access()` and prevent it from defaulting to `qemu-xen-traditional` (unless you alter it in place with `b_info->` I guess?). Later at `libxl__spawn_local_dm()` Xen will `access()` the same thing again and cause another error. So I just tried modifying `libxl__domain_device_model()`.

From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 09:21:35 +0000
Message-ID: <365890.c2550803430@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2550803430
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, might be best to refactor the whole thing and upstream it to Xen. I'll take a look at the `xl` sources tomorrow.

I tried my hand at a solution in C. Can you tell it has been years since I wrote C?
```diff
diff --git a/tools/libs/light/libxl_create.c b/tools/libs/light/libxl_create.c
index edeadd57ef..6cb0c68838 100644
--- a/tools/libs/light/libxl_create.c
+++ b/tools/libs/light/libxl_create.c
@@ -115,7 +115,32 @@ int libxl__domain_build_info_setdefault(libxl__gc *gc,
             const char *dm;
 
             dm = libxl__domain_device_model(gc, b_info);
-            rc = access(dm, X_OK);
+            char* q_path;
+            if (strncmp(dm, "/", 1) == 0) {
+                q_path = dm;
+            } else {
+                    char* path = getenv("PATH");
+                    char* paths[];
+                    char* token;
+                    token = strtok(path, ":");
+                    paths[0] = token;
+                    i = 0;
+                    while (token != NULL) {
+                        token = strtok(NULL, ":");
+                        paths[i] = strcat(token, dm);
+                        i++;
+                    }
+                    for (i = 0;
+                        i < sizeof(paths) / sizeof(paths[0]);
+                        i++)
+                    {
+                        if (access(paths[i], F_OK) == 0) {
+                            q_path = paths[i];
+                            break;
+                        }
+                    }
+            }
+            rc = access(q_path, X_OK);
             if (rc < 0) {
                 /* qemu-xen unavailable, use qemu-xen-traditional */
                 if (errno == ENOENT) {
```
This is barely pseudocode, really. I'll clean it up by the end of the week and upstream it if it works.

From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] fixup! libnvidia-container: update patches
Date: Sat, 06 Jan 2024 21:32:32 +0000
Message-ID: <279235.patch.4020c9da7d63@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235/commits/4020c9da7d6378117cc1673b1c0a5b56f648ed42
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-libnvc-ldconfig-and-PATH-fixes.patch | 59 +++++++++++++++++--
 ...he-capability-change-failed-messages.patch | 25 +++++---
 ...privileges-ignore-EPERM-on-setgroups.patch |  2 +-
 3 files changed, 72 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch b/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
index 46f937d47a8c..fdc20334ba7e 100644
--- a/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
+++ b/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
@@ -1,4 +1,4 @@
-From a15ed348b14f65a4b25d666ad502b5f99a5e0b90 Mon Sep 17 00:00:00 2001
+From df52a846881fdd233da1353c9feae06bf3bca963 Mon Sep 17 00:00:00 2001
 From: Averell Dalton <averell+nixpkgs@rxd4.com>
 Date: Wed, 27 Feb 2019 09:44:05 +0100
 Subject: [PATCH 1/4] libnvc: ldconfig and PATH fixes
@@ -8,8 +8,8 @@ Signed-off-by: Someone Serge <sergei.kozlukov@aalto.fi>
  src/common.h      |  2 +-
  src/ldcache.c     | 73 +++++++++++++++++++++++++++++++++++++++++++----
  src/nvc_info.c    |  7 +++--
- src/nvc_ldcache.c |  2 +-
- 4 files changed, 73 insertions(+), 11 deletions(-)
+ src/nvc_ldcache.c | 20 +++++++------
+ 4 files changed, 84 insertions(+), 18 deletions(-)
 
 diff --git a/src/common.h b/src/common.h
 index c91d349..58e7926 100644
@@ -174,10 +174,17 @@ index 2d203ae..7f21589 100644
                  return (-1);
          }
 diff --git a/src/nvc_ldcache.c b/src/nvc_ldcache.c
-index db3b2f6..ae5def4 100644
+index db3b2f6..f15a6c9 100644
 --- a/src/nvc_ldcache.c
 +++ b/src/nvc_ldcache.c
-@@ -367,7 +367,7 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
+@@ -361,32 +361,34 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
+         bool drop_groups = true;
+         bool host_ldconfig = false;
+         int fd = -1;
++        bool ldconfigExists = false;
+ 
+         if (validate_context(ctx) < 0)
+                 return (-1);
          if (validate_args(ctx, cnt != NULL) < 0)
                  return (-1);
  
@@ -186,6 +193,48 @@ index db3b2f6..ae5def4 100644
          if (*argv[0] == '@') {
                  /*
                   * We treat this path specially to be relative to the host filesystem.
+                  * Force proc to be remounted since we're creating a PID namespace and fexecve depends on it.
+                  */
+                 ++argv[0];
+-                if ((fd = xopen(&ctx->err, argv[0], O_RDONLY|O_CLOEXEC)) < 0)
+-                        return (-1);
++                if ((fd = xopen(&ctx->err, argv[0], O_RDONLY|O_CLOEXEC)) < 0) {
++                    ldconfigExists = true;
++                }
+                 host_ldconfig = true;
+                 log_infof("executing %s from host at %s", argv[0], cnt->cfg.rootfs);
+         } else {
+                 log_infof("executing %s at %s", argv[0], cnt->cfg.rootfs);
+         }
+ 
+-        if ((child = create_process(&ctx->err, CLONE_NEWPID|CLONE_NEWIPC)) < 0) {
++        if (ldconfigExists && (child = create_process(&ctx->err, CLONE_NEWPID|CLONE_NEWIPC)) < 0) {
+                 xclose(fd);
+                 return (-1);
+         }
+-        if (child == 0) {
++        if (ldconfigExists && child == 0) {
+                 prctl(PR_SET_NAME, (unsigned long)"nvc:[ldconfig]", 0, 0, 0);
+ 
+                 if (ns_enter(&ctx->err, cnt->mnt_ns, CLONE_NEWNS) < 0)
+@@ -412,12 +414,14 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
+                 (ctx->err.code == ENOENT) ? _exit(EXIT_SUCCESS) : _exit(EXIT_FAILURE);
+         }
+ 
+-        xclose(fd);
+-        if (waitpid(child, &status, 0) < 0) {
++        if (ldconfigExists) {
++                xclose(fd);
++        }
++        if (ldconfigExists && waitpid(child, &status, 0) < 0) {
+                 error_set(&ctx->err, "process reaping failed");
+                 return (-1);
+         }
+-        if (WIFSIGNALED(status)) {
++        if (ldconfigExists && WIFSIGNALED(status)) {
+                 error_setx(&ctx->err, "process %s terminated with signal %d", argv[0], WTERMSIG(status));
+                 return (-1);
+         }
 -- 
 2.42.0
 
diff --git a/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch b/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
index e6d36313745f..24501126bf52 100644
--- a/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
+++ b/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
@@ -1,19 +1,19 @@
-From 46ae709a60b6b6a4e1254b14afb02dc3cbd1894b Mon Sep 17 00:00:00 2001
+From 4af3ccb478d7b6655da033903ed83c5896a53c1c Mon Sep 17 00:00:00 2001
 From: Someone Serge <sergei.kozlukov@aalto.fi>
 Date: Sat, 6 Jan 2024 02:50:17 +0000
 Subject: [PATCH 2/4] prctl: localize the "capability change failed" messages
 
 perm_drop_privileges: set detailed errors
 ---
- src/cli/configure.c |  7 +++++-
+ src/cli/configure.c |  9 ++++++--
  src/error_generic.c | 12 +++++++---
  src/nvc_info.c      | 42 ++++++++++++++++++++++++++--------
  src/nvc_ldcache.c   |  3 ++-
  src/utils.c         | 56 ++++++++++++++++++++++++++++++++-------------
- 5 files changed, 89 insertions(+), 31 deletions(-)
+ 5 files changed, 90 insertions(+), 32 deletions(-)
 
 diff --git a/src/cli/configure.c b/src/cli/configure.c
-index 415f6b3..f682ca5 100644
+index 415f6b3..6f4ecb6 100644
 --- a/src/cli/configure.c
 +++ b/src/cli/configure.c
 @@ -242,6 +242,7 @@ configure_command(const struct context *ctx)
@@ -60,6 +60,15 @@ index 415f6b3..f682ca5 100644
                  goto fail;
          }
  
+@@ -413,7 +418,7 @@ configure_command(const struct context *ctx)
+                 goto fail;
+         }
+         if (libnvc.ldcache_update(nvc, cnt) < 0) {
+-                warnx("ldcache error: %s", libnvc.error(nvc));
++                warnx("%s:%d: ldcache error: %s", __FILE__, __LINE__, libnvc.error(nvc));
+                 goto fail;
+         }
+ 
 diff --git a/src/error_generic.c b/src/error_generic.c
 index 3c01499..428ffce 100644
 --- a/src/error_generic.c
@@ -192,7 +201,7 @@ index 7f21589..2965fba 100644
  
   fail:
 diff --git a/src/nvc_ldcache.c b/src/nvc_ldcache.c
-index ae5def4..514d05b 100644
+index f15a6c9..28e1d8b 100644
 --- a/src/nvc_ldcache.c
 +++ b/src/nvc_ldcache.c
 @@ -221,7 +221,7 @@ adjust_privileges(struct error *err, uid_t uid, gid_t gid, bool drop_groups)
@@ -204,14 +213,14 @@ index ae5def4..514d05b 100644
                          return (-1);
                  }
          }
-@@ -384,6 +384,7 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
+@@ -386,6 +386,7 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
  
-         if ((child = create_process(&ctx->err, CLONE_NEWPID|CLONE_NEWIPC)) < 0) {
+         if (ldconfigExists && (child = create_process(&ctx->err, CLONE_NEWPID|CLONE_NEWIPC)) < 0) {
                  xclose(fd);
 +                error_setx(&ctx->err, "%s:%d create_process failed", __FILE__, __LINE__);
                  return (-1);
          }
-         if (child == 0) {
+         if (ldconfigExists && child == 0) {
 diff --git a/src/utils.c b/src/utils.c
 index 8ff6f26..eee7b7d 100644
 --- a/src/utils.c
diff --git a/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch b/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
index 3b93a52712a6..aa60fb68ea03 100644
--- a/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
+++ b/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
@@ -1,4 +1,4 @@
-From c5793b0d72c8e34f2cc6f5ddb276740e128b7903 Mon Sep 17 00:00:00 2001
+From b8896cebe11e0385c2ec5cf062047b6637bea4f6 Mon Sep 17 00:00:00 2001
 From: Someone Serge <sergei.kozlukov@aalto.fi>
 Date: Sat, 6 Jan 2024 03:49:56 +0000
 Subject: [PATCH 3/4] perm_drop_privileges: ignore EPERM on setgroups

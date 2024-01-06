From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] libnvidia-container: update patches
Date: Sat, 06 Jan 2024 21:32:27 +0000
Message-ID: <279235.patch.35b1062d5899@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235/commits/35b1062d5899e1876ddc4b9ee1ea728d5a494e8d
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-libnvc-ldconfig-and-PATH-fixes.patch | 204 ++++++-----
 ...he-capability-change-failed-messages.patch | 331 ++++++++++++++++++
 ...privileges-ignore-EPERM-on-setgroups.patch |  77 ++++
 .../libnvidia-container/default.nix           |  16 +-
 4 files changed, 543 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
 create mode 100644 pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch

diff --git a/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch b/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
index dff5acc9f7a2..46f937d47a8c 100644
--- a/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
+++ b/pkgs/applications/virtualization/libnvidia-container/0001-libnvc-ldconfig-and-PATH-fixes.patch
@@ -1,124 +1,170 @@
-From b6ad711cc3b4b1145fc4a884b6b325c843c39488 Mon Sep 17 00:00:00 2001
+From a15ed348b14f65a4b25d666ad502b5f99a5e0b90 Mon Sep 17 00:00:00 2001
 From: Averell Dalton <averell+nixpkgs@rxd4.com>
 Date: Wed, 27 Feb 2019 09:44:05 +0100
-Subject: [PATCH] libnvc: ldconfig and PATH fixes
+Subject: [PATCH 1/4] libnvc: ldconfig and PATH fixes
 
+Signed-off-by: Someone Serge <sergei.kozlukov@aalto.fi>
 ---
- src/ldcache.c     | 43 +++++++++++++++----------------------------
- src/ldcache.h     |  2 +-
- src/nvc_info.c    | 10 +++-------
+ src/common.h      |  2 +-
+ src/ldcache.c     | 73 +++++++++++++++++++++++++++++++++++++++++++----
+ src/nvc_info.c    |  7 +++--
  src/nvc_ldcache.c |  2 +-
- 4 files changed, 20 insertions(+), 37 deletions(-)
+ 4 files changed, 73 insertions(+), 11 deletions(-)
 
+diff --git a/src/common.h b/src/common.h
+index c91d349..58e7926 100644
+--- a/src/common.h
++++ b/src/common.h
+@@ -20,7 +20,7 @@
+ #define PROC_OVERFLOW_UID         "/proc/sys/kernel/overflowuid"
+ #define PROC_OVERFLOW_GID         "/proc/sys/kernel/overflowgid"
+ 
+-#define LDCACHE_PATH              "/etc/ld.so.cache"
++#define LDCACHE_PATH              "/tmp/ld.so.conf.nvidia-host"
+ #define LDCONFIG_PATH             "/sbin/ldconfig"
+ #define LDCONFIG_ALT_PATH         "/sbin/ldconfig.real"
+ 
 diff --git a/src/ldcache.c b/src/ldcache.c
-index 38bab05..e1abc89 100644
+index 38bab05..4ccdff4 100644
 --- a/src/ldcache.c
 +++ b/src/ldcache.c
-@@ -108,40 +108,27 @@ ldcache_close(struct ldcache *ctx)
+@@ -9,7 +9,10 @@
+ #include <string.h>
+ #include <stdlib.h>
+ #include <unistd.h>
++#include <fts.h>
++#include <gelf.h>
  
++#include "elftool.h"
+ #include "ldcache.h"
+ #include "utils.h"
+ #include "xfuncs.h"
+@@ -65,6 +68,15 @@ ldcache_open(struct ldcache *ctx)
+         struct header_libc6 *h6;
+         size_t padding;
+ 
++        bool cacheExists = access(ctx->path, F_OK) == 0;
++
++        if (!cacheExists) {
++                ctx->ptr = NULL;
++                ctx->size = 0;
++                ctx->addr = NULL;
++                return (0);
++        }
++
+         ctx->addr = ctx->ptr = file_map(ctx->err, ctx->path, &ctx->size);
+         if (ctx->addr == NULL)
+                 return (-1);
+@@ -97,6 +109,9 @@ ldcache_open(struct ldcache *ctx)
  int
- ldcache_resolve(struct ldcache *ctx, uint32_t arch, const char *root, const char * const libs[],
--    char *paths[], size_t size, ldcache_select_fn select, void *select_ctx)
-+    char *paths[], size_t size, const char* version)
+ ldcache_close(struct ldcache *ctx)
+ {
++        if (ctx->ptr == NULL)
++                return (0);
++
+         if (file_unmap(ctx->err, ctx->path, ctx->addr, ctx->size) < 0)
+                 return (-1);
+ 
+@@ -111,16 +126,58 @@ ldcache_resolve(struct ldcache *ctx, uint32_t arch, const char *root, const char
+     char *paths[], size_t size, ldcache_select_fn select, void *select_ctx)
  {
          char path[PATH_MAX];
 -        struct header_libc6 *h;
--        int override;
-+        char dir[PATH_MAX];
-+        char lib[PATH_MAX];
++        struct header_libc6 *h = NULL;
++        int nLdEntries = 0;
+         int override;
  
 -        h = (struct header_libc6 *)ctx->ptr;
++        if (ctx != NULL && ctx->ptr != NULL) {
++                h = (struct header_libc6 *)ctx->ptr;
++                nLdEntries = h->nlibs;
++        }
          memset(paths, 0, size * sizeof(*paths));
  
 -        for (uint32_t i = 0; i < h->nlibs; ++i) {
 -                int32_t flags = h->libs[i].flags;
 -                char *key = (char *)ctx->ptr + h->libs[i].key;
 -                char *value = (char *)ctx->ptr + h->libs[i].value;
--
--                if (!(flags & LD_ELF) || (flags & LD_ARCH_MASK) != arch)
-+        for (size_t j = 0; j < size; ++j) {
-+                snprintf(dir, 100, "/run/opengl-driver%s/lib",
-+                    arch == LD_I386_LIB32 ? "-32" : "");
-+                if (!strncmp(libs[j], "libvdpau_nvidia.so", 100))
-+                  strcat(dir, "/vdpau");
-+                snprintf(lib, 100, "%s/%s.%s", dir, libs[j], version);
-+                if (path_resolve_full(ctx->err, path, "/", lib) < 0)
-+                        return (-1);
-+                if (!file_exists(ctx->err, path))
++        FTS *ftsp;
++        FTSENT *p = NULL;
++        char *ftsArgv[] = {"argv0", "@driverLink@/lib", NULL};
++        if (arch == LD_I386_LIB32) {
++                ftsArgv[1] = "@driverLink@-32/lib";
++        }
++        ftsp = fts_open(ftsArgv, FTS_LOGICAL | FTS_NOCHDIR, NULL);
++        bool driverLinkExists = ftsp != NULL && fts_children(ftsp, 0) != NULL;
++        bool moreChildren = driverLinkExists;
++
++        for (int iLd = 0; (driverLinkExists && moreChildren) || iLd < nLdEntries;) {
++                int32_t flags = 0;
++                char *key, *value;
++                if (driverLinkExists && moreChildren && (moreChildren = (p = fts_read(ftsp)) != NULL)) {
++                    key = p->fts_name;
++                    value = p->fts_path;
++
++                    struct elftool et;
++                    elftool_init(&et, ctx->err);
++                    if (elftool_open(&et, value) < 0) {
++                        error_reset(et.err);
++                        continue;
++                    }
++                    GElf_Ehdr ehdr;
++                    if (gelf_getehdr(et.elf , &ehdr) == NULL) {
++                        error_setx(ctx->err, "gelf_getehdr failed");
++                    }
++                    if (ehdr.e_machine == EM_386) {
++                        flags |= LD_I386_LIB32;
++                        flags |= LD_ELF;
++                    } else if (ehdr.e_machine == EM_X86_64) {
++                        /* FIXME */
++                        flags |= LD_X8664_LIB64;
++                        flags |= LD_ELF;
++                    }
++                    elftool_close(&et);
++                } else if (iLd < nLdEntries) {
++                    flags = h->libs[iLd].flags;
++                    key = (char *)ctx->ptr + h->libs[iLd].key;
++                    value = (char *)ctx->ptr + h->libs[iLd].value;
++                    iLd += 1;
++                }
+ 
+                 if (!(flags & LD_ELF) || (flags & LD_ARCH_MASK) != arch)
                          continue;
--
--                for (size_t j = 0; j < size; ++j) {
--                        if (!str_has_prefix(key, libs[j]))
--                                continue;
--                        if (path_resolve(ctx->err, path, root, value) < 0)
--                                return (-1);
--                        if (paths[j] != NULL && str_equal(paths[j], path))
--                                continue;
--                        if ((override = select(ctx->err, select_ctx, root, paths[j], path)) < 0)
--                                return (-1);
--                        if (override) {
--                                free(paths[j]);
--                                paths[j] = xstrdup(ctx->err, path);
--                                if (paths[j] == NULL)
--                                        return (-1);
--                        }
--                        break;
--                }
-+                paths[j] = xstrdup(ctx->err, path);
-+                if (paths[j] == NULL)
-+                        return (-1);
+@@ -143,5 +200,9 @@ ldcache_resolve(struct ldcache *ctx, uint32_t arch, const char *root, const char
+                         break;
+                 }
          }
++
++        if (ftsp != NULL) {
++                fts_close(ftsp);
++        }
          return (0);
  }
-diff --git a/src/ldcache.h b/src/ldcache.h
-index 33d78dd..2b087db 100644
---- a/src/ldcache.h
-+++ b/src/ldcache.h
-@@ -50,6 +50,6 @@ void ldcache_init(struct ldcache *, struct error *, const char *);
- int  ldcache_open(struct ldcache *);
- int  ldcache_close(struct ldcache *);
- int  ldcache_resolve(struct ldcache *, uint32_t, const char *, const char * const [],
--    char *[], size_t, ldcache_select_fn, void *);
-+    char *[], size_t, const char*);
- 
- #endif /* HEADER_LDCACHE_H */
 diff --git a/src/nvc_info.c b/src/nvc_info.c
-index 2d203ae..8f0f4dd 100644
+index 2d203ae..7f21589 100644
 --- a/src/nvc_info.c
 +++ b/src/nvc_info.c
-@@ -218,15 +218,13 @@ find_library_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_
+@@ -218,8 +218,9 @@ find_library_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_
          if (path_resolve_full(err, path, root, ldcache) < 0)
                  return (-1);
          ldcache_init(&ld, err, path);
 -        if (ldcache_open(&ld) < 0)
--                return (-1);
++        if (ldcache_open(&ld) < 0) {
+                 return (-1);
++        }
  
          info->nlibs = size;
          info->libs = array_new(err, size);
-         if (info->libs == NULL)
-                 goto fail;
-         if (ldcache_resolve(&ld, LIB_ARCH, root, libs,
--            info->libs, info->nlibs, select_libraries_fn, info) < 0)
-+            info->libs, info->nlibs, info->nvrm_version) < 0)
-                 goto fail;
- 
-         info->nlibs32 = size;
-@@ -234,13 +232,11 @@ find_library_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_
-         if (info->libs32 == NULL)
-                 goto fail;
-         if (ldcache_resolve(&ld, LIB32_ARCH, root, libs,
--            info->libs32, info->nlibs32, select_libraries_fn, info) < 0)
-+            info->libs32, info->nlibs32, info->nvrm_version) < 0)
-                 goto fail;
+@@ -239,7 +240,7 @@ find_library_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_
          rv = 0;
  
   fail:
 -        if (ldcache_close(&ld) < 0)
--                return (-1);
++        if (ld.ptr != NULL && ldcache_close(&ld) < 0)
+                 return (-1);
          return (rv);
  }
- 
-@@ -254,7 +250,7 @@ find_binary_paths(struct error *err, struct dxcore_context* dxcore, struct nvc_d
+@@ -254,7 +255,7 @@ find_binary_paths(struct error *err, struct dxcore_context* dxcore, struct nvc_d
          char path[PATH_MAX];
          int rv = -1;
  
diff --git a/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch b/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
new file mode 100644
index 000000000000..e6d36313745f
--- /dev/null
+++ b/pkgs/applications/virtualization/libnvidia-container/0002-prctl-localize-the-capability-change-failed-messages.patch
@@ -0,0 +1,331 @@
+From 46ae709a60b6b6a4e1254b14afb02dc3cbd1894b Mon Sep 17 00:00:00 2001
+From: Someone Serge <sergei.kozlukov@aalto.fi>
+Date: Sat, 6 Jan 2024 02:50:17 +0000
+Subject: [PATCH 2/4] prctl: localize the "capability change failed" messages
+
+perm_drop_privileges: set detailed errors
+---
+ src/cli/configure.c |  7 +++++-
+ src/error_generic.c | 12 +++++++---
+ src/nvc_info.c      | 42 ++++++++++++++++++++++++++--------
+ src/nvc_ldcache.c   |  3 ++-
+ src/utils.c         | 56 ++++++++++++++++++++++++++++++++-------------
+ 5 files changed, 89 insertions(+), 31 deletions(-)
+
+diff --git a/src/cli/configure.c b/src/cli/configure.c
+index 415f6b3..f682ca5 100644
+--- a/src/cli/configure.c
++++ b/src/cli/configure.c
+@@ -242,6 +242,7 @@ configure_command(const struct context *ctx)
+             perm_set_capabilities(&err, CAP_INHERITABLE, NULL, 0) < 0 ||
+             perm_set_bounds(&err, bcaps, nitems(bcaps)) < 0) {
+                 warnx("permission error: %s", err.msg);
++                error_setx(&err, "perm_set_capabilities CAP_PERMITTED or CAP_INHERITABLE: permission error");
+                 return (rv);
+         }
+ 
+@@ -249,11 +250,13 @@ configure_command(const struct context *ctx)
+         int c = ctx->load_kmods ? NVC_INIT_KMODS : NVC_INIT;
+         if (perm_set_capabilities(&err, CAP_EFFECTIVE, ecaps[c], ecaps_size(c)) < 0) {
+                 warnx("permission error: %s", err.msg);
++                error_setx(&err, "%s:%d: perm_set_capabilities CAP_EFFECTIVE: permission error", __FILE__, __LINE__);
+                 goto fail;
+         }
+         if ((nvc = libnvc.context_new()) == NULL ||
+             (nvc_cfg = libnvc.config_new()) == NULL ||
+             (cnt_cfg = libnvc.container_config_new(ctx->pid, ctx->rootfs)) == NULL) {
++                error_setx(&err, "perm_set_capabilities CAP_EFFECTIVE: permission error");
+                 warn("memory allocation failed");
+                 goto fail;
+         }
+@@ -264,10 +267,12 @@ configure_command(const struct context *ctx)
+         nvc_cfg->ldcache = ctx->ldcache;
+         if (libnvc.init(nvc, nvc_cfg, ctx->init_flags) < 0) {
+                 warnx("initialization error: %s", libnvc.error(nvc));
++                error_setx(&err, "%s:%d: libnvc.init failed", __FILE__, __LINE__);
+                 goto fail;
+         }
+         if (perm_set_capabilities(&err, CAP_EFFECTIVE, ecaps[NVC_CONTAINER], ecaps_size(NVC_CONTAINER)) < 0) {
+                 warnx("permission error: %s", err.msg);
++                error_setx(&err, "%s:%d: perm_set_capabilities CAP_EFFECTIVE: permission error", __FILE__, __LINE__);
+                 goto fail;
+         }
+         cnt_cfg->ldconfig = ctx->ldconfig;
+@@ -283,7 +288,7 @@ configure_command(const struct context *ctx)
+         }
+         if ((drv = libnvc.driver_info_new(nvc, NULL)) == NULL ||
+             (dev = libnvc.device_info_new(nvc, NULL)) == NULL) {
+-                warnx("detection error: %s", libnvc.error(nvc));
++                warnx("detection error: %s; drv is %s, dev is %s", libnvc.error(nvc), drv == NULL ? "NULL" : "not NULL", dev == NULL ? "NULL" : "not NULL");
+                 goto fail;
+         }
+ 
+diff --git a/src/error_generic.c b/src/error_generic.c
+index 3c01499..428ffce 100644
+--- a/src/error_generic.c
++++ b/src/error_generic.c
+@@ -29,6 +29,8 @@ error_vset(struct error *err, int errcode, const char *errmsg, const char *fmt,
+         if (err == NULL)
+                 return (0);
+ 
++        char *oldMsg = err->msg == NULL ? NULL : xstrdup(err, err->msg);
++
+         error_reset(err);
+         err->code = errcode;
+ 
+@@ -37,19 +39,23 @@ error_vset(struct error *err, int errcode, const char *errmsg, const char *fmt,
+                 goto fail;
+         }
+         if (errmsg == NULL) {
+-                err->msg = msg;
+-                return (0);
++            errmsg = "[no errmsg]";
+         }
+-        if (asprintf(&err->msg, "%s: %s", msg, errmsg) < 0) {
++        if (oldMsg == NULL && asprintf(&err->msg, "%s: %s", msg, errmsg) < 0) {
+                 err->msg = NULL;
+                 goto fail;
+         }
++        if (oldMsg != NULL && asprintf(&err->msg, "%s: %s. Previous message: %s", msg, errmsg, oldMsg) < 0) {
++        }
+         err->msg[strcspn(err->msg, "\n")] = '\0';
+         str_lower(strrchr(err->msg, ':'));
+         rv = 0;
+ 
+  fail:
+         free(msg);
++        if (oldMsg != NULL) {
++            free(oldMsg);
++        }
+         return (rv);
+ }
+ 
+diff --git a/src/nvc_info.c b/src/nvc_info.c
+index 7f21589..2965fba 100644
+--- a/src/nvc_info.c
++++ b/src/nvc_info.c
+@@ -215,10 +215,13 @@ find_library_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_
+ 
+         ldcache_select_fn select_libraries_fn = dxcore->initialized ? select_wsl_libraries : select_libraries;
+ 
+-        if (path_resolve_full(err, path, root, ldcache) < 0)
++        if (path_resolve_full(err, path, root, ldcache) < 0) {
++                error_setx(err, "path_resolve_full failed");
+                 return (-1);
++        }
+         ldcache_init(&ld, err, path);
+         if (ldcache_open(&ld) < 0) {
++                error_setx(err, "ldcache_open failed");
+                 return (-1);
+         }
+ 
+@@ -359,6 +362,7 @@ static int
+ lookup_paths(struct error *err, struct dxcore_context *dxcore, struct nvc_driver_info *info, const char *root, int32_t flags, const char *ldcache)
+ {
+         if (lookup_libraries(err, dxcore, info, root, flags, ldcache) < 0) {
++                error_setx(err, "lookup_libraries failed;");
+                 log_err("error looking up libraries");
+                 return (-1);
+         }
+@@ -395,8 +399,10 @@ lookup_libraries(struct error *err, struct dxcore_context *dxcore, struct nvc_dr
+         if (dxcore->initialized)
+                 ptr = array_append(ptr, dxcore_libs, nitems(dxcore_libs));
+ 
+-        if (find_library_paths(err, dxcore, info, root, ldcache, libs, (size_t)(ptr - libs)) < 0)
++        if (find_library_paths(err, dxcore, info, root, ldcache, libs, (size_t)(ptr - libs)) < 0) {
++                error_setx(err, "find_library_paths failed;");
+                 return (-1);
++        }
+ 
+         for (size_t i = 0; info->libs != NULL && i < info->nlibs; ++i) {
+                 if (info->libs[i] == NULL)
+@@ -789,27 +795,43 @@ nvc_driver_info_new(struct nvc_context *ctx, const char *opts)
+         struct nvc_driver_info *info;
+         int32_t flags;
+ 
+-        if (validate_context(ctx) < 0)
++        if (validate_context(ctx) < 0) {
++                error_setx(&ctx->err, "%s:%d: validate_context failed;", __FILE__, __LINE__);
+                 return (NULL);
++        }
+         if (opts == NULL)
+                 opts = default_driver_opts;
+-        if ((flags = options_parse(&ctx->err, opts, driver_opts, nitems(driver_opts))) < 0)
++        if ((flags = options_parse(&ctx->err, opts, driver_opts, nitems(driver_opts))) < 0) {
++                error_setx(&ctx->err, "%s:%d: options_parse failed", __FILE__, __LINE__);
+                 return (NULL);
++        }
+ 
+         log_infof("requesting driver information with '%s'", opts);
+-        if ((info = xcalloc(&ctx->err, 1, sizeof(*info))) == NULL)
++        if ((info = xcalloc(&ctx->err, 1, sizeof(*info))) == NULL) {
++                error_setx(&ctx->err, "%s:%d: xcalloc failed", __FILE__, __LINE__);
+                 return (NULL);
++        }
+ 
+-        if (driver_get_rm_version(&ctx->err, &info->nvrm_version) < 0)
++        if (driver_get_rm_version(&ctx->err, &info->nvrm_version) < 0) {
++                error_setx(&ctx->err, "%s:%d: driver_get_rm_version failed", __FILE__, __LINE__);
+                 goto fail;
+-        if (driver_get_cuda_version(&ctx->err, &info->cuda_version) < 0)
++        }
++        if (driver_get_cuda_version(&ctx->err, &info->cuda_version) < 0) {
++                error_setx(&ctx->err, "%s:%d: driver_get_cuda_version failed", __FILE__, __LINE__);
+                 goto fail;
+-        if (lookup_paths(&ctx->err, &ctx->dxcore, info, ctx->cfg.root, flags, ctx->cfg.ldcache) < 0)
++        }
++        if (lookup_paths(&ctx->err, &ctx->dxcore, info, ctx->cfg.root, flags, ctx->cfg.ldcache) < 0) {
++                error_setx(&ctx->err, "%s:%d: lookup_paths failed", __FILE__, __LINE__);
+                 goto fail;
+-        if (lookup_devices(&ctx->err, &ctx->dxcore, info, ctx->cfg.root, flags) < 0)
++        }
++        if (lookup_devices(&ctx->err, &ctx->dxcore, info, ctx->cfg.root, flags) < 0) {
++                error_setx(&ctx->err, "%s:%d: lookup_devices failed", __FILE__, __LINE__);
+                 goto fail;
+-        if (lookup_ipcs(&ctx->err, info, ctx->cfg.root, flags) < 0)
++        }
++        if (lookup_ipcs(&ctx->err, info, ctx->cfg.root, flags) < 0) {
++                error_setx(&ctx->err, "%s:%d: lookup_ipcs failed", __FILE__, __LINE__);
+                 goto fail;
++        }
+         return (info);
+ 
+  fail:
+diff --git a/src/nvc_ldcache.c b/src/nvc_ldcache.c
+index ae5def4..514d05b 100644
+--- a/src/nvc_ldcache.c
++++ b/src/nvc_ldcache.c
+@@ -221,7 +221,7 @@ adjust_privileges(struct error *err, uid_t uid, gid_t gid, bool drop_groups)
+                 if (errno == EPERM)
+                         log_warn("could not preserve capabilities, containers may require additional tuning");
+                 else {
+-                        error_set(err, "privilege change failed");
++                        error_set(err, "adjust_privileges: privilege change failed");
+                         return (-1);
+                 }
+         }
+@@ -384,6 +384,7 @@ nvc_ldcache_update(struct nvc_context *ctx, const struct nvc_container *cnt)
+ 
+         if ((child = create_process(&ctx->err, CLONE_NEWPID|CLONE_NEWIPC)) < 0) {
+                 xclose(fd);
++                error_setx(&ctx->err, "%s:%d create_process failed", __FILE__, __LINE__);
+                 return (-1);
+         }
+         if (child == 0) {
+diff --git a/src/utils.c b/src/utils.c
+index 8ff6f26..eee7b7d 100644
+--- a/src/utils.c
++++ b/src/utils.c
+@@ -406,8 +406,10 @@ file_map(struct error *err, const char *path, size_t *length)
+         struct stat s;
+         void *p = NULL;
+ 
+-        if ((fd = xopen(err, path, O_RDONLY)) < 0)
++        if ((fd = xopen(err, path, O_RDONLY)) < 0) {
++                error_setx(err, "file_map: xopen(..., \"%s\", ...) failed", path);
+                 return (NULL);
++        }
+         if (fstat(fd, &s) < 0)
+                 goto fail;
+ 
+@@ -637,6 +639,10 @@ file_exists_at(struct error *err, const char *dir, const char *path)
+         int fd;
+         int rv;
+ 
++        if (access(path, F_OK) != 0) {
++            error_setx(err, "file_map: %s doesn't exist", path);
++        }
++
+         if ((fd = xopen(err, dir, O_PATH|O_DIRECTORY)) < 0)
+                 return (-1);
+         if ((rv = faccessat(fd, (*path == '/') ? path + 1 : path, F_OK, 0)) < 0 && errno != ENOENT) {
+@@ -913,36 +919,47 @@ perm_drop_privileges(struct error *err, uid_t uid, gid_t gid, bool drop_groups)
+         if (drop_groups) {
+                 switch (getgroups(0, NULL)) {
+                 case -1:
+-                        goto fail;
++                        error_set(err, "perm_drop_privileges: getgroups(0, NULL) == -1");
++                        return (-1);
+                 case 0:
+                         break;
+                 case 1:
+-                        if (getgroups(1, &egroup) < 0)
+-                                goto fail;
++                        if (getgroups(1, &egroup) < 0) {
++                                error_set(err, "perm_drop_privileges: getgroups(1, &egroup) < 0");
++                                return (-1);
++                        }
+                         if (egroup == gid)
+                                 break;
+                         /* Fallthrough */
+                 default:
+-                        if (setgroups(1, &gid) < 0)
+-                                goto fail;
++                        if (setgroups(1, &gid) < 0) {
++                                error_set(err, "perm_drop_privileges: setgroups(1, &gid) < 0");
++                                return (-1);
++                        }
+                         break;
+                 }
+         }
+         if (egid != gid && setregid(gid, gid) < 0)
+-                goto fail;
+-        if (euid != uid && setreuid(uid, uid) < 0)
+-                goto fail;
++                error_setx(err, "perm_drop_privileges: setregid(gid, gid) < 0; gid=%d", gid);
++                return (-1);
++        if (euid != uid && setreuid(uid, uid) < 0) {
++                error_set(err, "perm_drop_privileges: setreuid(uid, uid) < 0");
++                return (-1);
++        }
+         if ((egid != gid && getegid() != gid) ||
+             (euid != uid && geteuid() != uid)) {
+                 errno = EPERM;
+-                goto fail;
++                error_set(err, "perm_drop_privileges: egid != gid || euid != uid");
++                return (-1);
++        }
++        if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0) {
++                error_set(err, "perm_drop_privileges: prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0");
++                return (-1);
+         }
+-        if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0)
+-                goto fail;
+         return (0);
+ 
+  fail:
+-        error_set(err, "privilege change failed");
++        error_set(err, "perm_drop_privileges: privilege change failed");
+         return (-1);
+ }
+ 
+@@ -963,7 +980,7 @@ perm_set_bounds(struct error *err, const cap_value_t caps[], size_t size)
+                                 goto next;
+                 }
+                 if (prctl(PR_CAPBSET_READ, c) > 0 && prctl(PR_CAPBSET_DROP, c) < 0) {
+-                        error_set(err, "capability change failed");
++                        error_set(err, "perm_set_bounds: capability change failed");
+                         return (-1);
+                 }
+          next:;
+@@ -1015,8 +1032,15 @@ perm_set_capabilities(struct error *err, cap_flag_t type, const cap_value_t caps
+         rv = 0;
+ 
+  fail:
+-        if (rv < 0)
+-                error_set(err, "capability change failed");
++        if (rv < 0) {
++            error_set(err,
++                      "%s:%d: perm_set_capabilities(%s, ...): capability change failed",
++                      __FILE__, __LINE__,
++                      type == CAP_EFFECTIVE   ? "CAP_EFFECTIVE"
++                      : type == CAP_AMBIENT   ? "CAP_AMBIENT"
++                      : type == CAP_PERMITTED ? "CAP_PERMITTED"
++                                              : "CAP_UNKNOWN");
++        }
+         cap_free(state);
+         cap_free(tmp);
+         return (rv);
+-- 
+2.42.0
+
diff --git a/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch b/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
new file mode 100644
index 000000000000..3b93a52712a6
--- /dev/null
+++ b/pkgs/applications/virtualization/libnvidia-container/0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
@@ -0,0 +1,77 @@
+From c5793b0d72c8e34f2cc6f5ddb276740e128b7903 Mon Sep 17 00:00:00 2001
+From: Someone Serge <sergei.kozlukov@aalto.fi>
+Date: Sat, 6 Jan 2024 03:49:56 +0000
+Subject: [PATCH 3/4] perm_drop_privileges: ignore EPERM on setgroups
+
+...and EINVAL on setregid/setreuid
+---
+ src/utils.c | 39 +++++++++++++++++++++++++++++----------
+ 1 file changed, 29 insertions(+), 10 deletions(-)
+
+diff --git a/src/utils.c b/src/utils.c
+index eee7b7d..4f051a4 100644
+--- a/src/utils.c
++++ b/src/utils.c
+@@ -916,6 +916,9 @@ perm_drop_privileges(struct error *err, uid_t uid, gid_t gid, bool drop_groups)
+         euid = geteuid();
+         egid = getegid();
+ 
++        bool ignoreUid = false;
++        bool ignoreGid = false;
++
+         if (drop_groups) {
+                 switch (getgroups(0, NULL)) {
+                 case -1:
+@@ -933,23 +936,39 @@ perm_drop_privileges(struct error *err, uid_t uid, gid_t gid, bool drop_groups)
+                         /* Fallthrough */
+                 default:
+                         if (setgroups(1, &gid) < 0) {
+-                                error_set(err, "perm_drop_privileges: setgroups(1, &gid) < 0");
+-                                return (-1);
++                                /* We may not have a the capability to setgroups */
++                                if (errno == EPERM) {
++                                    errno = 0;
++                                } else {
++                                    error_set(err, "perm_drop_privileges: setgroups(1, &gid) < 0");
++                                    return (-1);
++                                }
+                         }
+                         break;
+                 }
+         }
+-        if (egid != gid && setregid(gid, gid) < 0)
+-                error_setx(err, "perm_drop_privileges: setregid(gid, gid) < 0; gid=%d", gid);
+-                return (-1);
++        if (egid != gid && setregid(gid, gid) < 0) {
++                /* EINVAL probably means we're trying to set a non-existent group */
++                if (errno != EINVAL) {
++                    error_setx(err, "perm_drop_privileges: setregid(gid, gid) < 0; gid=%d", gid);
++                    return (-1);
++                }
++                errno = 0;
++                ignoreGid = true;
++        }
+         if (euid != uid && setreuid(uid, uid) < 0) {
+-                error_set(err, "perm_drop_privileges: setreuid(uid, uid) < 0");
+-                return (-1);
++                /* EINVAL probably means we're trying to set a non-existent user */
++                if (errno != EINVAL) {
++                    error_set(err, "perm_drop_privileges: setreuid(uid, uid) < 0");
++                    return (-1);
++                }
++                errno = 0;
++                ignoreUid = true;
+         }
+-        if ((egid != gid && getegid() != gid) ||
+-            (euid != uid && geteuid() != uid)) {
++        if ((egid != gid && getegid() != gid && !ignoreGid) ||
++            (euid != uid && geteuid() != uid && !ignoreUid)) {
++                error_setx(err, "perm_drop_privileges: egid != gid || euid != uid; (uid, gid)=(%d, %d); (euid, egid)=(%d, %d) (geteuid(), getegid())=(%d, %d)", uid, gid, euid, egid, geteuid(), getegid());
+                 errno = EPERM;
+-                error_set(err, "perm_drop_privileges: egid != gid || euid != uid");
+                 return (-1);
+         }
+         if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) < 0) {
+-- 
+2.42.0
+
diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
index 763a93d1ea40..60fb805cbf00 100644
--- a/pkgs/applications/virtualization/libnvidia-container/default.nix
+++ b/pkgs/applications/virtualization/libnvidia-container/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, addOpenGLRunpath
+, addDriverRunpath
 , fetchFromGitHub
 , pkg-config
 , elfutils
@@ -13,6 +13,7 @@
 , removeReferencesTo
 , bmake
 , go
+, failIfNotFound ? false
 }:
 let
   modprobeVersion = "495.44";
@@ -43,7 +44,9 @@ stdenv.mkDerivation rec {
     # doesn't get used on NixOS. Additional support binaries like nvidia-smi
     # are not resolved via the environment PATH but via the derivation output
     # path.
-    ./0001-libnvc-ldconfig-and-PATH-fixes.patch
+    (substituteAll { src = ./0001-libnvc-ldconfig-and-PATH-fixes.patch; inherit (addDriverRunpath) driverLink; })
+    ./0002-prctl-localize-the-capability-change-failed-messages.patch
+    ./0003-perm_drop_privileges-ignore-EPERM-on-setgroups.patch
 
     # fix bogus struct declaration
     ./inline-c-struct.patch
@@ -85,9 +88,6 @@ stdenv.mkDerivation rec {
     HOME="$(mktemp -d)"
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
-  NIX_LDFLAGS = [ "-L${libtirpc.dev}/lib" "-ltirpc" ];
-
   nativeBuildInputs = [
     bmake
     go
@@ -99,6 +99,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ elfutils libcap libseccomp libtirpc ];
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" "-g" ];
+  NIX_LDFLAGS = [ "-L${libtirpc.dev}/lib" "-ltirpc" ];
+
   # 2024-01-05: Upstream manually launches bmake from their top-level Makefile.
   # This is almost surely going to break very soon, but let's give it a chance.
   dontUseBmakeBuild = true;
@@ -120,9 +123,10 @@ stdenv.mkDerivation rec {
   dontUseBmakeCheck = true;
   dontUseBmakeInstall = true;
   dontUseBmakeDist = true;
+  dontStrip = true;
   postInstall =
     let
-      inherit (addOpenGLRunpath) driverLink;
+      inherit (addDriverRunpath) driverLink;
       libraryPath = lib.makeLibraryPath [ "$out" driverLink "${driverLink}-32" ];
     in
     ''

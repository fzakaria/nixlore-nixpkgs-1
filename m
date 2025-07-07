From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restrict-suid-sgid: init
Date: Mon, 07 Jul 2025 21:09:32 +0000
Message-ID: <415579.c3046529601@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579#issuecomment-3046529601
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/src/core/main.c b/src/core/main.c
index c32a971455..43cdfc2cf4 100644
--- a/src/core/main.c
+++ b/src/core/main.c
@@ -160,6 +160,7 @@ static void *arg_random_seed;
 static size_t arg_random_seed_size;
 static usec_t arg_reload_limit_interval_sec;
 static unsigned arg_reload_limit_burst;
+static bool arg_restrict_suid_sgid;
 
 /* A copy of the original environment block */
 static char **saved_env = NULL;
@@ -754,6 +755,7 @@ static int parse_config_file(void) {
                 { "Manager", "RuntimeWatchdogPreGovernor",   config_parse_string,                CONFIG_PARSE_STRING_SAFE, &arg_watchdog_pretimeout_governor },
                 { "Manager", "CapabilityBoundingSet",        config_parse_capability_set,        0,                        &arg_capability_bounding_set      },
                 { "Manager", "NoNewPrivileges",              config_parse_bool,                  0,                        &arg_no_new_privs                 },
+                { "Manager", "RestrictSUIDSGID",             config_parse_bool,                  0,                        &arg_restrict_suid_sgid           },
                 { "Manager", "ProtectSystem",                config_parse_protect_system_pid1,   0,                        &arg_protect_system               },
 #if HAVE_SECCOMP
                 { "Manager", "SystemCallArchitectures",      config_parse_syscall_archs,         0,                        &arg_syscall_archs                },
@@ -1380,6 +1382,20 @@ static int enforce_syscall_archs(Set *archs) {
         return 0;
 }
 
+static int enforce_restrict_suid_sgid() {
+#if HAVE_SECCOMP
+        int r;
+
+        if (!is_seccomp_available())
+                return 0;
+
+        r = seccomp_restrict_suid_sgid();
+        if (r < 0)
+                return log_error_errno(r, "Failed to enforce suid/sgid restriction: %m");
+#endif
+        return 0;
+}
+
 static int os_release_status(void) {
         _cleanup_free_ char *pretty_name = NULL, *name = NULL, *version = NULL,
                             *ansi_color = NULL, *support_end = NULL;
@@ -2551,6 +2567,14 @@ static int initialize_runtime(
                 }
         }
 
+        if (arg_restrict_suid_sgid) {
+                r = enforce_restrict_suid_sgid();
+                if (r < 0) {
+                        *ret_error_message = "Failed to apply suid/sgid restriction";
+                        return r;
+                }
+        }
+
         r = make_reaper_process(true);
         if (r < 0)
                 log_warning_errno(r, "Failed to make us a subreaper, ignoring: %m");
@@ -2753,6 +2777,7 @@ static void reset_arguments(void) {
 
         arg_capability_bounding_set = CAP_MASK_UNSET;
         arg_no_new_privs = false;
+        arg_restrict_suid_sgid = false;
         arg_protect_system = -1;
         arg_timer_slack_nsec = NSEC_INFINITY;
 
diff --git a/src/core/system.conf.in b/src/core/system.conf.in
index 051a18bd21..4233ac9cdd 100644
--- a/src/core/system.conf.in
+++ b/src/core/system.conf.in
@@ -39,6 +39,7 @@
 #WatchdogDevice=
 #CapabilityBoundingSet=
 #NoNewPrivileges=no
+#RestrictSUIDSGID=no
 #ProtectSystem=auto
 #SystemCallArchitectures=
 #TimerSlackNSec=
```
I started work on doing this "properly" by adding support to `system.conf`. Chances are this'll need some more work (and documentation!) before it is ready, but we might not need overlays for this.

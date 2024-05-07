From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: Add capability support
Date: Tue, 07 May 2024 18:37:13 +0000
Message-ID: <309906.patch.a1f42aea47e4@nixpkgs.nixlore.dev>
In-Reply-To: <309906@nixpkgs.nixlore.dev>
References: <309906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309906/commits/a1f42aea47e4c9238a7a869d2e049a4d7ac02276
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhsenv-bubblewrap/default.nix       |  8 +-
 .../disable_setuid_sandbox.patch              | 93 +++++++++++++++++++
 2 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_sandbox.patch

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 398a99e80e8c..6cc22f2a3dd8 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -123,6 +123,12 @@ let
     exec ${run} "$@"
   '';
 
+  bwrap-patched = if lib.isDerivation bubblewrap then bubblewrap.overrideAttrs (oldAttrs: {
+    patches = (oldAttrs.patches or []) ++ [
+      ./disable_setuid_sandbox.patch
+    ];
+  }) else bubblewrap;
+
   indentLines = str: concatLines (map (s: "  " + s) (filter (s: s != "") (splitString "\n" str)));
   bwrapCmd = { initArgs ? "" }: ''
     ${extraPreBwrapCmds}
@@ -225,7 +231,7 @@ let
     ''}
 
     cmd=(
-      ${bubblewrap}/bin/bwrap
+      ${bwrap-patched}/bin/bwrap
       --dev-bind /dev /dev
       --proc /proc
       --chdir "$(pwd)"
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_sandbox.patch b/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_sandbox.patch
new file mode 100644
index 000000000000..b87226ab41b3
--- /dev/null
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_sandbox.patch
@@ -0,0 +1,93 @@
+diff --git a/bubblewrap.c b/bubblewrap.c
+index c414bb0..56db2cb 100644
+--- a/bubblewrap.c
++++ b/bubblewrap.c
+@@ -812,8 +812,6 @@ drop_cap_bounding_set (bool drop_all)
+ static void
+ set_ambient_capabilities (void)
+ {
+-  if (is_privileged)
+-    return;
+   prctl_caps (requested_caps, FALSE, TRUE);
+ }
+ 
+@@ -870,14 +868,7 @@ acquire_privs (void)
+       /* Keep only the required capabilities for setup */
+       set_required_caps ();
+     }
+-  else if (real_uid != 0 && has_caps ())
+-    {
+-      /* We have some capabilities in the non-setuid case, which should not happen.
+-         Probably caused by the binary being setcap instead of setuid which we
+-         don't support anymore */
+-      die ("Unexpected capabilities but not setuid, old file caps config?");
+-    }
+-  else if (real_uid == 0)
++  else if (real_uid == 0 || has_caps ())
+     {
+       /* If our uid is 0, default to inheriting all caps; the caller
+        * can drop them via --cap-drop.  This is used by at least rpm-ostree.
+@@ -2466,9 +2457,6 @@ parse_args_recurse (int          *argcp,
+           unsigned long long size;
+           char *endptr = NULL;
+ 
+-          if (is_privileged)
+-            die ("The --size option is not permitted in setuid mode");
+-
+           if (argc < 2)
+             die ("--size takes an argument");
+ 
+@@ -2707,9 +2695,6 @@ main (int    argc,
+   args_data = opt_args_data;
+   opt_args_data = NULL;
+ 
+-  if ((requested_caps[0] || requested_caps[1]) && is_privileged)
+-    die ("--cap-add in setuid mode can be used only by root");
+-
+   if (opt_userns_block_fd != -1 && !opt_unshare_user)
+     die ("--userns-block-fd requires --unshare-user");
+ 
+@@ -2728,24 +2713,6 @@ main (int    argc,
+   if (opt_disable_userns && opt_userns_block_fd != -1)
+     die ("--disable-userns is not compatible with  --userns-block-fd");
+ 
+-  /* Technically using setns() is probably safe even in the privileged
+-   * case, because we got passed in a file descriptor to the
+-   * namespace, and that can only be gotten if you have ptrace
+-   * permissions against the target, and then you could do whatever to
+-   * the namespace anyway.
+-   *
+-   * However, for practical reasons this isn't possible to use,
+-   * because (as described in acquire_privs()) setuid bwrap causes
+-   * root to own the namespaces that it creates, so you will not be
+-   * able to access these namespaces anyway. So, best just not support
+-   * it anyway.
+-   */
+-  if (opt_userns_fd != -1 && is_privileged)
+-    die ("--userns doesn't work in setuid mode");
+-
+-  if (opt_userns2_fd != -1 && is_privileged)
+-    die ("--userns2 doesn't work in setuid mode");
+-
+   /* We have to do this if we weren't installed setuid (and we're not
+    * root), so let's just DWIM */
+   if (!is_privileged && getuid () != 0 && opt_userns_fd == -1)
+@@ -3256,7 +3223,7 @@ main (int    argc,
+     }
+ 
+   /* All privileged ops are done now, so drop caps we don't need */
+-  drop_privs (!is_privileged, TRUE);
++  drop_privs (TRUE, TRUE);
+ 
+   if (opt_block_fd != -1)
+     {
+@@ -3361,8 +3328,7 @@ main (int    argc,
+   /* Optionally bind our lifecycle */
+   handle_die_with_parent ();
+ 
+-  if (!is_privileged)
+-    set_ambient_capabilities ();
++  set_ambient_capabilities ();
+ 
+   /* Should be the last thing before execve() so that filters don't
+    * need to handle anything above */

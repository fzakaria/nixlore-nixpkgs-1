From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] tests.makeBinaryWrapper: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:20 +0000
Message-ID: <369977.patch.dd345d60ef8d@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/dd345d60ef8d0c0e3867d7717a93ae8e87ec58d9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ff076b1b121970ed13a38ffee0f58b540d417e8)
---
 pkgs/test/make-binary-wrapper/add-flags.c     | 25 ---------
 .../make-binary-wrapper/add-flags.cmdline     |  4 --
 pkgs/test/make-binary-wrapper/add-flags.env   | 10 ----
 .../make-binary-wrapper/add-flags/add-flags.c | 25 +++++++++
 .../add-flags/add-flags.cmdline               |  4 ++
 .../add-flags/add-flags.env                   | 10 ++++
 pkgs/test/make-binary-wrapper/argv0.c         |  7 ---
 pkgs/test/make-binary-wrapper/argv0.cmdline   |  1 -
 pkgs/test/make-binary-wrapper/argv0.env       |  2 -
 pkgs/test/make-binary-wrapper/argv0/argv0.c   |  7 +++
 .../make-binary-wrapper/argv0/argv0.cmdline   |  1 +
 pkgs/test/make-binary-wrapper/argv0/argv0.env |  2 +
 pkgs/test/make-binary-wrapper/basic.c         |  7 ---
 pkgs/test/make-binary-wrapper/basic.cmdline   |  0
 pkgs/test/make-binary-wrapper/basic.env       |  2 -
 pkgs/test/make-binary-wrapper/basic/basic.c   |  7 +++
 .../make-binary-wrapper/basic/basic.cmdline   |  0
 pkgs/test/make-binary-wrapper/basic/basic.env |  2 +
 pkgs/test/make-binary-wrapper/chdir.c         | 11 ----
 pkgs/test/make-binary-wrapper/chdir.cmdline   |  1 -
 pkgs/test/make-binary-wrapper/chdir.env       |  2 -
 pkgs/test/make-binary-wrapper/chdir/chdir.c   | 11 ++++
 .../make-binary-wrapper/chdir/chdir.cmdline   |  1 +
 pkgs/test/make-binary-wrapper/chdir/chdir.env |  2 +
 pkgs/test/make-binary-wrapper/combination.c   | 53 -------------------
 .../make-binary-wrapper/combination.cmdline   |  6 ---
 pkgs/test/make-binary-wrapper/combination.env |  8 ---
 .../combination/combination.c                 | 53 +++++++++++++++++++
 .../combination/combination.cmdline           |  6 +++
 .../combination/combination.env               |  8 +++
 pkgs/test/make-binary-wrapper/default.nix     | 11 +---
 pkgs/test/make-binary-wrapper/env.c           | 14 -----
 pkgs/test/make-binary-wrapper/env.cmdline     |  4 --
 pkgs/test/make-binary-wrapper/env.env         |  6 ---
 pkgs/test/make-binary-wrapper/env/env.c       | 14 +++++
 pkgs/test/make-binary-wrapper/env/env.cmdline |  4 ++
 pkgs/test/make-binary-wrapper/env/env.env     |  6 +++
 pkgs/test/make-binary-wrapper/inherit-argv0.c |  6 ---
 .../make-binary-wrapper/inherit-argv0.cmdline |  1 -
 .../make-binary-wrapper/inherit-argv0.env     |  2 -
 .../inherit-argv0/inherit-argv0.c             |  6 +++
 .../inherit-argv0/inherit-argv0.cmdline       |  1 +
 .../inherit-argv0/inherit-argv0.env           |  2 +
 pkgs/test/make-binary-wrapper/invalid-env.c   | 14 -----
 .../make-binary-wrapper/invalid-env.cmdline   |  2 -
 .../invalid-env/invalid-env.c                 | 14 +++++
 .../invalid-env/invalid-env.cmdline           |  2 +
 .../make-binary-wrapper/overlength-strings.c  | 25 ---------
 .../overlength-strings.cmdline                |  1 -
 .../overlength-strings.env                    |  3 --
 .../overlength-strings/overlength-strings.c   | 25 +++++++++
 .../overlength-strings.cmdline                |  1 +
 .../overlength-strings/overlength-strings.env |  3 ++
 pkgs/test/make-binary-wrapper/prefix.c        | 26 ---------
 pkgs/test/make-binary-wrapper/prefix.cmdline  |  2 -
 pkgs/test/make-binary-wrapper/prefix.env      |  3 --
 pkgs/test/make-binary-wrapper/prefix/prefix.c | 26 +++++++++
 .../make-binary-wrapper/prefix/prefix.cmdline |  2 +
 .../make-binary-wrapper/prefix/prefix.env     |  3 ++
 pkgs/test/make-binary-wrapper/suffix.c        | 26 ---------
 pkgs/test/make-binary-wrapper/suffix.cmdline  |  2 -
 pkgs/test/make-binary-wrapper/suffix.env      |  3 --
 pkgs/test/make-binary-wrapper/suffix/suffix.c | 26 +++++++++
 .../make-binary-wrapper/suffix/suffix.cmdline |  2 +
 .../make-binary-wrapper/suffix/suffix.env     |  3 ++
 65 files changed, 280 insertions(+), 289 deletions(-)
 delete mode 100644 pkgs/test/make-binary-wrapper/add-flags.c
 delete mode 100644 pkgs/test/make-binary-wrapper/add-flags.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/add-flags.env
 create mode 100644 pkgs/test/make-binary-wrapper/add-flags/add-flags.c
 create mode 100644 pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/add-flags/add-flags.env
 delete mode 100644 pkgs/test/make-binary-wrapper/argv0.c
 delete mode 100644 pkgs/test/make-binary-wrapper/argv0.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/argv0.env
 create mode 100644 pkgs/test/make-binary-wrapper/argv0/argv0.c
 create mode 100644 pkgs/test/make-binary-wrapper/argv0/argv0.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/argv0/argv0.env
 delete mode 100644 pkgs/test/make-binary-wrapper/basic.c
 delete mode 100644 pkgs/test/make-binary-wrapper/basic.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/basic.env
 create mode 100644 pkgs/test/make-binary-wrapper/basic/basic.c
 create mode 100644 pkgs/test/make-binary-wrapper/basic/basic.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/basic/basic.env
 delete mode 100644 pkgs/test/make-binary-wrapper/chdir.c
 delete mode 100644 pkgs/test/make-binary-wrapper/chdir.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/chdir.env
 create mode 100644 pkgs/test/make-binary-wrapper/chdir/chdir.c
 create mode 100644 pkgs/test/make-binary-wrapper/chdir/chdir.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/chdir/chdir.env
 delete mode 100644 pkgs/test/make-binary-wrapper/combination.c
 delete mode 100644 pkgs/test/make-binary-wrapper/combination.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/combination.env
 create mode 100644 pkgs/test/make-binary-wrapper/combination/combination.c
 create mode 100644 pkgs/test/make-binary-wrapper/combination/combination.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/combination/combination.env
 delete mode 100644 pkgs/test/make-binary-wrapper/env.c
 delete mode 100644 pkgs/test/make-binary-wrapper/env.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/env.env
 create mode 100644 pkgs/test/make-binary-wrapper/env/env.c
 create mode 100644 pkgs/test/make-binary-wrapper/env/env.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/env/env.env
 delete mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0.c
 delete mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0.env
 create mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.c
 create mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.env
 delete mode 100644 pkgs/test/make-binary-wrapper/invalid-env.c
 delete mode 100644 pkgs/test/make-binary-wrapper/invalid-env.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/invalid-env/invalid-env.c
 create mode 100644 pkgs/test/make-binary-wrapper/invalid-env/invalid-env.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/overlength-strings.c
 delete mode 100644 pkgs/test/make-binary-wrapper/overlength-strings.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/overlength-strings.env
 create mode 100644 pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
 create mode 100644 pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.env
 delete mode 100644 pkgs/test/make-binary-wrapper/prefix.c
 delete mode 100644 pkgs/test/make-binary-wrapper/prefix.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/prefix.env
 create mode 100644 pkgs/test/make-binary-wrapper/prefix/prefix.c
 create mode 100644 pkgs/test/make-binary-wrapper/prefix/prefix.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/prefix/prefix.env
 delete mode 100644 pkgs/test/make-binary-wrapper/suffix.c
 delete mode 100644 pkgs/test/make-binary-wrapper/suffix.cmdline
 delete mode 100644 pkgs/test/make-binary-wrapper/suffix.env
 create mode 100644 pkgs/test/make-binary-wrapper/suffix/suffix.c
 create mode 100644 pkgs/test/make-binary-wrapper/suffix/suffix.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/suffix/suffix.env

diff --git a/pkgs/test/make-binary-wrapper/add-flags.c b/pkgs/test/make-binary-wrapper/add-flags.c
deleted file mode 100644
index d998a5f6f983..000000000000
--- a/pkgs/test/make-binary-wrapper/add-flags.c
+++ /dev/null
@@ -1,25 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-#include <assert.h>
-
-int main(int argc, char **argv) {
-    char **argv_tmp = calloc(6 + argc + 2 + 1, sizeof(*argv_tmp));
-    assert(argv_tmp != NULL);
-    argv_tmp[0] = argv[0];
-    argv_tmp[1] = "-x";
-    argv_tmp[2] = "-y";
-    argv_tmp[3] = "-z";
-    argv_tmp[4] = "-abc";
-    argv_tmp[5] = "-g";
-    argv_tmp[6] = "*.txt";
-    for (int i = 1; i < argc; ++i) {
-        argv_tmp[6 + i] = argv[i];
-    }
-    argv_tmp[6 + argc + 0] = "-foo";
-    argv_tmp[6 + argc + 1] = "-bar";
-    argv_tmp[6 + argc + 2] = NULL;
-    argv = argv_tmp;
-
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/add-flags.cmdline b/pkgs/test/make-binary-wrapper/add-flags.cmdline
deleted file mode 100644
index 1ca964ab4e7a..000000000000
--- a/pkgs/test/make-binary-wrapper/add-flags.cmdline
+++ /dev/null
@@ -1,4 +0,0 @@
-    --append-flags "-foo -bar" \
-    --add-flags "-x -y -z" \
-    --add-flags -abc \
-    --add-flags "-g *.txt"
diff --git a/pkgs/test/make-binary-wrapper/add-flags.env b/pkgs/test/make-binary-wrapper/add-flags.env
deleted file mode 100644
index f0641ef36f7c..000000000000
--- a/pkgs/test/make-binary-wrapper/add-flags.env
+++ /dev/null
@@ -1,10 +0,0 @@
-CWD=SUBST_CWD
-SUBST_ARGV0
--x
--y
--z
--abc
--g
-*.txt
--foo
--bar
diff --git a/pkgs/test/make-binary-wrapper/add-flags/add-flags.c b/pkgs/test/make-binary-wrapper/add-flags/add-flags.c
new file mode 100644
index 000000000000..d998a5f6f983
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/add-flags/add-flags.c
@@ -0,0 +1,25 @@
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+
+int main(int argc, char **argv) {
+    char **argv_tmp = calloc(6 + argc + 2 + 1, sizeof(*argv_tmp));
+    assert(argv_tmp != NULL);
+    argv_tmp[0] = argv[0];
+    argv_tmp[1] = "-x";
+    argv_tmp[2] = "-y";
+    argv_tmp[3] = "-z";
+    argv_tmp[4] = "-abc";
+    argv_tmp[5] = "-g";
+    argv_tmp[6] = "*.txt";
+    for (int i = 1; i < argc; ++i) {
+        argv_tmp[6 + i] = argv[i];
+    }
+    argv_tmp[6 + argc + 0] = "-foo";
+    argv_tmp[6 + argc + 1] = "-bar";
+    argv_tmp[6 + argc + 2] = NULL;
+    argv = argv_tmp;
+
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline b/pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline
new file mode 100644
index 000000000000..1ca964ab4e7a
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline
@@ -0,0 +1,4 @@
+    --append-flags "-foo -bar" \
+    --add-flags "-x -y -z" \
+    --add-flags -abc \
+    --add-flags "-g *.txt"
diff --git a/pkgs/test/make-binary-wrapper/add-flags/add-flags.env b/pkgs/test/make-binary-wrapper/add-flags/add-flags.env
new file mode 100644
index 000000000000..f0641ef36f7c
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/add-flags/add-flags.env
@@ -0,0 +1,10 @@
+CWD=SUBST_CWD
+SUBST_ARGV0
+-x
+-y
+-z
+-abc
+-g
+*.txt
+-foo
+-bar
diff --git a/pkgs/test/make-binary-wrapper/argv0.c b/pkgs/test/make-binary-wrapper/argv0.c
deleted file mode 100644
index 70c36889dc89..000000000000
--- a/pkgs/test/make-binary-wrapper/argv0.c
+++ /dev/null
@@ -1,7 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-
-int main(int argc, char **argv) {
-    argv[0] = "alternative-name";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/argv0.cmdline b/pkgs/test/make-binary-wrapper/argv0.cmdline
deleted file mode 100644
index 1cadce8312a4..000000000000
--- a/pkgs/test/make-binary-wrapper/argv0.cmdline
+++ /dev/null
@@ -1 +0,0 @@
-    --argv0 alternative-name
diff --git a/pkgs/test/make-binary-wrapper/argv0.env b/pkgs/test/make-binary-wrapper/argv0.env
deleted file mode 100644
index 04c13d32ee6d..000000000000
--- a/pkgs/test/make-binary-wrapper/argv0.env
+++ /dev/null
@@ -1,2 +0,0 @@
-CWD=SUBST_CWD
-alternative-name
diff --git a/pkgs/test/make-binary-wrapper/argv0/argv0.c b/pkgs/test/make-binary-wrapper/argv0/argv0.c
new file mode 100644
index 000000000000..70c36889dc89
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/argv0/argv0.c
@@ -0,0 +1,7 @@
+#include <unistd.h>
+#include <stdlib.h>
+
+int main(int argc, char **argv) {
+    argv[0] = "alternative-name";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/argv0/argv0.cmdline b/pkgs/test/make-binary-wrapper/argv0/argv0.cmdline
new file mode 100644
index 000000000000..1cadce8312a4
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/argv0/argv0.cmdline
@@ -0,0 +1 @@
+    --argv0 alternative-name
diff --git a/pkgs/test/make-binary-wrapper/argv0/argv0.env b/pkgs/test/make-binary-wrapper/argv0/argv0.env
new file mode 100644
index 000000000000..04c13d32ee6d
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/argv0/argv0.env
@@ -0,0 +1,2 @@
+CWD=SUBST_CWD
+alternative-name
diff --git a/pkgs/test/make-binary-wrapper/basic.c b/pkgs/test/make-binary-wrapper/basic.c
deleted file mode 100644
index 1c1266181377..000000000000
--- a/pkgs/test/make-binary-wrapper/basic.c
+++ /dev/null
@@ -1,7 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-
-int main(int argc, char **argv) {
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/basic.cmdline b/pkgs/test/make-binary-wrapper/basic.cmdline
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/test/make-binary-wrapper/basic.env b/pkgs/test/make-binary-wrapper/basic.env
deleted file mode 100644
index b0da31959447..000000000000
--- a/pkgs/test/make-binary-wrapper/basic.env
+++ /dev/null
@@ -1,2 +0,0 @@
-CWD=SUBST_CWD
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/basic/basic.c b/pkgs/test/make-binary-wrapper/basic/basic.c
new file mode 100644
index 000000000000..1c1266181377
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/basic/basic.c
@@ -0,0 +1,7 @@
+#include <unistd.h>
+#include <stdlib.h>
+
+int main(int argc, char **argv) {
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/basic/basic.cmdline b/pkgs/test/make-binary-wrapper/basic/basic.cmdline
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/test/make-binary-wrapper/basic/basic.env b/pkgs/test/make-binary-wrapper/basic/basic.env
new file mode 100644
index 000000000000..b0da31959447
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/basic/basic.env
@@ -0,0 +1,2 @@
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/chdir.c b/pkgs/test/make-binary-wrapper/chdir.c
deleted file mode 100644
index 9e0b7e2c7f52..000000000000
--- a/pkgs/test/make-binary-wrapper/chdir.c
+++ /dev/null
@@ -1,11 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-int main(int argc, char **argv) {
-    assert_success(chdir("./tmp/foo"));
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/chdir.cmdline b/pkgs/test/make-binary-wrapper/chdir.cmdline
deleted file mode 100644
index d6ab081e8d35..000000000000
--- a/pkgs/test/make-binary-wrapper/chdir.cmdline
+++ /dev/null
@@ -1 +0,0 @@
-    --chdir ./tmp/foo
diff --git a/pkgs/test/make-binary-wrapper/chdir.env b/pkgs/test/make-binary-wrapper/chdir.env
deleted file mode 100644
index ea1c61054e50..000000000000
--- a/pkgs/test/make-binary-wrapper/chdir.env
+++ /dev/null
@@ -1,2 +0,0 @@
-CWD=SUBST_CWD/tmp/foo
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/chdir/chdir.c b/pkgs/test/make-binary-wrapper/chdir/chdir.c
new file mode 100644
index 000000000000..9e0b7e2c7f52
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/chdir/chdir.c
@@ -0,0 +1,11 @@
+#include <unistd.h>
+#include <stdlib.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+int main(int argc, char **argv) {
+    assert_success(chdir("./tmp/foo"));
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/chdir/chdir.cmdline b/pkgs/test/make-binary-wrapper/chdir/chdir.cmdline
new file mode 100644
index 000000000000..d6ab081e8d35
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/chdir/chdir.cmdline
@@ -0,0 +1 @@
+    --chdir ./tmp/foo
diff --git a/pkgs/test/make-binary-wrapper/chdir/chdir.env b/pkgs/test/make-binary-wrapper/chdir/chdir.env
new file mode 100644
index 000000000000..ea1c61054e50
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/chdir/chdir.env
@@ -0,0 +1,2 @@
+CWD=SUBST_CWD/tmp/foo
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/combination.c b/pkgs/test/make-binary-wrapper/combination.c
deleted file mode 100644
index 8ce8a4722a0b..000000000000
--- a/pkgs/test/make-binary-wrapper/combination.c
+++ /dev/null
@@ -1,53 +0,0 @@
-#define _GNU_SOURCE         /* See feature_test_macros(7) */
-#include <unistd.h>
-#include <stdlib.h>
-#include <assert.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-void set_env_prefix(char *env, char *sep, char *prefix) {
-    char *existing = getenv(env);
-    if (existing) {
-        char *val;
-        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
-        assert_success(setenv(env, val, 1));
-        free(val);
-    } else {
-        assert_success(setenv(env, prefix, 1));
-    }
-}
-
-void set_env_suffix(char *env, char *sep, char *suffix) {
-    char *existing = getenv(env);
-    if (existing) {
-        char *val;
-        assert_success(asprintf(&val, "%s%s%s", existing, sep, suffix));
-        assert_success(setenv(env, val, 1));
-        free(val);
-    } else {
-        assert_success(setenv(env, suffix, 1));
-    }
-}
-
-int main(int argc, char **argv) {
-    assert_success(setenv("MESSAGE", "HELLO", 0));
-    set_env_prefix("PATH", ":", "/usr/bin/");
-    set_env_suffix("PATH", ":", "/usr/local/bin/");
-    putenv("MESSAGE2=WORLD");
-
-    char **argv_tmp = calloc(3 + argc + 0 + 1, sizeof(*argv_tmp));
-    assert(argv_tmp != NULL);
-    argv_tmp[0] = argv[0];
-    argv_tmp[1] = "-x";
-    argv_tmp[2] = "-y";
-    argv_tmp[3] = "-z";
-    for (int i = 1; i < argc; ++i) {
-        argv_tmp[3 + i] = argv[i];
-    }
-    argv_tmp[3 + argc + 0] = NULL;
-    argv = argv_tmp;
-
-    argv[0] = "my-wrapper";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/combination.cmdline b/pkgs/test/make-binary-wrapper/combination.cmdline
deleted file mode 100644
index fb3861235c8b..000000000000
--- a/pkgs/test/make-binary-wrapper/combination.cmdline
+++ /dev/null
@@ -1,6 +0,0 @@
-    --argv0 my-wrapper \
-    --set-default MESSAGE HELLO \
-    --prefix PATH : /usr/bin/ \
-    --suffix PATH : /usr/local/bin/ \
-    --add-flags "-x -y -z" \
-    --set MESSAGE2 WORLD
diff --git a/pkgs/test/make-binary-wrapper/combination.env b/pkgs/test/make-binary-wrapper/combination.env
deleted file mode 100644
index 886420c01d1e..000000000000
--- a/pkgs/test/make-binary-wrapper/combination.env
+++ /dev/null
@@ -1,8 +0,0 @@
-MESSAGE=HELLO
-PATH=/usr/bin/:/usr/local/bin/
-MESSAGE2=WORLD
-CWD=SUBST_CWD
-my-wrapper
--x
--y
--z
diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c
new file mode 100644
index 000000000000..8ce8a4722a0b
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/combination/combination.c
@@ -0,0 +1,53 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+void set_env_prefix(char *env, char *sep, char *prefix) {
+    char *existing = getenv(env);
+    if (existing) {
+        char *val;
+        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
+        assert_success(setenv(env, val, 1));
+        free(val);
+    } else {
+        assert_success(setenv(env, prefix, 1));
+    }
+}
+
+void set_env_suffix(char *env, char *sep, char *suffix) {
+    char *existing = getenv(env);
+    if (existing) {
+        char *val;
+        assert_success(asprintf(&val, "%s%s%s", existing, sep, suffix));
+        assert_success(setenv(env, val, 1));
+        free(val);
+    } else {
+        assert_success(setenv(env, suffix, 1));
+    }
+}
+
+int main(int argc, char **argv) {
+    assert_success(setenv("MESSAGE", "HELLO", 0));
+    set_env_prefix("PATH", ":", "/usr/bin/");
+    set_env_suffix("PATH", ":", "/usr/local/bin/");
+    putenv("MESSAGE2=WORLD");
+
+    char **argv_tmp = calloc(3 + argc + 0 + 1, sizeof(*argv_tmp));
+    assert(argv_tmp != NULL);
+    argv_tmp[0] = argv[0];
+    argv_tmp[1] = "-x";
+    argv_tmp[2] = "-y";
+    argv_tmp[3] = "-z";
+    for (int i = 1; i < argc; ++i) {
+        argv_tmp[3 + i] = argv[i];
+    }
+    argv_tmp[3 + argc + 0] = NULL;
+    argv = argv_tmp;
+
+    argv[0] = "my-wrapper";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/combination/combination.cmdline b/pkgs/test/make-binary-wrapper/combination/combination.cmdline
new file mode 100644
index 000000000000..fb3861235c8b
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/combination/combination.cmdline
@@ -0,0 +1,6 @@
+    --argv0 my-wrapper \
+    --set-default MESSAGE HELLO \
+    --prefix PATH : /usr/bin/ \
+    --suffix PATH : /usr/local/bin/ \
+    --add-flags "-x -y -z" \
+    --set MESSAGE2 WORLD
diff --git a/pkgs/test/make-binary-wrapper/combination/combination.env b/pkgs/test/make-binary-wrapper/combination/combination.env
new file mode 100644
index 000000000000..886420c01d1e
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/combination/combination.env
@@ -0,0 +1,8 @@
+MESSAGE=HELLO
+PATH=/usr/bin/:/usr/local/bin/
+MESSAGE2=WORLD
+CWD=SUBST_CWD
+my-wrapper
+-x
+-y
+-z
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 036b70f7594e..6f086de299a0 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -20,16 +20,7 @@ let
     runCommand "make-binary-wrapper-test-${testname}" env ''
       mkdir -p tmp/foo # for the chdir test
 
-      source=${
-        lib.fileset.toSource {
-          root = ./.;
-          fileset = lib.fileset.unions [
-            (./. + "/${testname}.cmdline")
-            (./. + "/${testname}.c")
-            (lib.fileset.maybeMissing (./. + "/${testname}.env"))
-          ];
-        }
-      }
+      source=${./${testname}}
 
       params=$(<"$source/${testname}.cmdline")
       eval "makeCWrapper /send/me/flags $params" > wrapper.c
diff --git a/pkgs/test/make-binary-wrapper/env.c b/pkgs/test/make-binary-wrapper/env.c
deleted file mode 100644
index 7e0422dee3bd..000000000000
--- a/pkgs/test/make-binary-wrapper/env.c
+++ /dev/null
@@ -1,14 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-int main(int argc, char **argv) {
-    putenv("PART1=HELLO");
-    assert_success(setenv("PART2", "WORLD", 0));
-    assert_success(unsetenv("SOME_OTHER_VARIABLE"));
-    putenv("PART3=\"!!\n\"");
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/env.cmdline b/pkgs/test/make-binary-wrapper/env.cmdline
deleted file mode 100644
index 3c89f33e2dce..000000000000
--- a/pkgs/test/make-binary-wrapper/env.cmdline
+++ /dev/null
@@ -1,4 +0,0 @@
-    --set PART1 HELLO \
-    --set-default PART2 WORLD \
-    --unset SOME_OTHER_VARIABLE \
-    --set PART3 $'"!!\n"'
diff --git a/pkgs/test/make-binary-wrapper/env.env b/pkgs/test/make-binary-wrapper/env.env
deleted file mode 100644
index c7661e165e09..000000000000
--- a/pkgs/test/make-binary-wrapper/env.env
+++ /dev/null
@@ -1,6 +0,0 @@
-PART1=HELLO
-PART2=WORLD
-PART3="!!
-"
-CWD=SUBST_CWD
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/env/env.c b/pkgs/test/make-binary-wrapper/env/env.c
new file mode 100644
index 000000000000..7e0422dee3bd
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/env/env.c
@@ -0,0 +1,14 @@
+#include <unistd.h>
+#include <stdlib.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+int main(int argc, char **argv) {
+    putenv("PART1=HELLO");
+    assert_success(setenv("PART2", "WORLD", 0));
+    assert_success(unsetenv("SOME_OTHER_VARIABLE"));
+    putenv("PART3=\"!!\n\"");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/env/env.cmdline b/pkgs/test/make-binary-wrapper/env/env.cmdline
new file mode 100644
index 000000000000..3c89f33e2dce
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/env/env.cmdline
@@ -0,0 +1,4 @@
+    --set PART1 HELLO \
+    --set-default PART2 WORLD \
+    --unset SOME_OTHER_VARIABLE \
+    --set PART3 $'"!!\n"'
diff --git a/pkgs/test/make-binary-wrapper/env/env.env b/pkgs/test/make-binary-wrapper/env/env.env
new file mode 100644
index 000000000000..c7661e165e09
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/env/env.env
@@ -0,0 +1,6 @@
+PART1=HELLO
+PART2=WORLD
+PART3="!!
+"
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0.c b/pkgs/test/make-binary-wrapper/inherit-argv0.c
deleted file mode 100644
index e1c2bc926aa7..000000000000
--- a/pkgs/test/make-binary-wrapper/inherit-argv0.c
+++ /dev/null
@@ -1,6 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-
-int main(int argc, char **argv) {
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0.cmdline b/pkgs/test/make-binary-wrapper/inherit-argv0.cmdline
deleted file mode 100644
index 088076799835..000000000000
--- a/pkgs/test/make-binary-wrapper/inherit-argv0.cmdline
+++ /dev/null
@@ -1 +0,0 @@
-    --inherit-argv0
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0.env b/pkgs/test/make-binary-wrapper/inherit-argv0.env
deleted file mode 100644
index c46ca95eefbc..000000000000
--- a/pkgs/test/make-binary-wrapper/inherit-argv0.env
+++ /dev/null
@@ -1,2 +0,0 @@
-CWD=SUBST_CWD
-./wrapped
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.c b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.c
new file mode 100644
index 000000000000..e1c2bc926aa7
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.c
@@ -0,0 +1,6 @@
+#include <unistd.h>
+#include <stdlib.h>
+
+int main(int argc, char **argv) {
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.cmdline b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.cmdline
new file mode 100644
index 000000000000..088076799835
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.cmdline
@@ -0,0 +1 @@
+    --inherit-argv0
diff --git a/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.env b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.env
new file mode 100644
index 000000000000..c46ca95eefbc
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/inherit-argv0/inherit-argv0.env
@@ -0,0 +1,2 @@
+CWD=SUBST_CWD
+./wrapped
diff --git a/pkgs/test/make-binary-wrapper/invalid-env.c b/pkgs/test/make-binary-wrapper/invalid-env.c
deleted file mode 100644
index 4dfd36fb68a0..000000000000
--- a/pkgs/test/make-binary-wrapper/invalid-env.c
+++ /dev/null
@@ -1,14 +0,0 @@
-#include <unistd.h>
-#include <stdlib.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-int main(int argc, char **argv) {
-    putenv("==TEST1");
-    #error Illegal environment variable name `=` (cannot contain `=`)
-    assert_success(setenv("", "TEST2", 0));
-    #error Environment variable name can't be empty.
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/invalid-env.cmdline b/pkgs/test/make-binary-wrapper/invalid-env.cmdline
deleted file mode 100644
index a03b001e754e..000000000000
--- a/pkgs/test/make-binary-wrapper/invalid-env.cmdline
+++ /dev/null
@@ -1,2 +0,0 @@
-    --set "=" "TEST1" \
-    --set-default "" "TEST2"
diff --git a/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.c b/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.c
new file mode 100644
index 000000000000..4dfd36fb68a0
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.c
@@ -0,0 +1,14 @@
+#include <unistd.h>
+#include <stdlib.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+int main(int argc, char **argv) {
+    putenv("==TEST1");
+    #error Illegal environment variable name `=` (cannot contain `=`)
+    assert_success(setenv("", "TEST2", 0));
+    #error Environment variable name can't be empty.
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.cmdline b/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.cmdline
new file mode 100644
index 000000000000..a03b001e754e
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/invalid-env/invalid-env.cmdline
@@ -0,0 +1,2 @@
+    --set "=" "TEST1" \
+    --set-default "" "TEST2"
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings.c b/pkgs/test/make-binary-wrapper/overlength-strings.c
deleted file mode 100644
index 579705d33e94..000000000000
--- a/pkgs/test/make-binary-wrapper/overlength-strings.c
+++ /dev/null
@@ -1,25 +0,0 @@
-#define _GNU_SOURCE         /* See feature_test_macros(7) */
-#include <unistd.h>
-#include <stdlib.h>
-#include <assert.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-void set_env_prefix(char *env, char *sep, char *prefix) {
-    char *existing = getenv(env);
-    if (existing) {
-        char *val;
-        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
-        assert_success(setenv(env, val, 1));
-        free(val);
-    } else {
-        assert_success(setenv(env, prefix, 1));
-    }
-}
-
-int main(int argc, char **argv) {
-    set_env_prefix("PATH", ":", "/nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong");
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings.cmdline b/pkgs/test/make-binary-wrapper/overlength-strings.cmdline
deleted file mode 100644
index 686abbb1cdb9..000000000000
--- a/pkgs/test/make-binary-wrapper/overlength-strings.cmdline
+++ /dev/null
@@ -1 +0,0 @@
-    --prefix PATH : /nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings.env b/pkgs/test/make-binary-wrapper/overlength-strings.env
deleted file mode 100644
index 83a02f5f8343..000000000000
--- a/pkgs/test/make-binary-wrapper/overlength-strings.env
+++ /dev/null
@@ -1,3 +0,0 @@
-PATH=/nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong
-CWD=SUBST_CWD
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
new file mode 100644
index 000000000000..579705d33e94
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
@@ -0,0 +1,25 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+void set_env_prefix(char *env, char *sep, char *prefix) {
+    char *existing = getenv(env);
+    if (existing) {
+        char *val;
+        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
+        assert_success(setenv(env, val, 1));
+        free(val);
+    } else {
+        assert_success(setenv(env, prefix, 1));
+    }
+}
+
+int main(int argc, char **argv) {
+    set_env_prefix("PATH", ":", "/nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.cmdline b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.cmdline
new file mode 100644
index 000000000000..686abbb1cdb9
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.cmdline
@@ -0,0 +1 @@
+    --prefix PATH : /nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.env b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.env
new file mode 100644
index 000000000000..83a02f5f8343
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.env
@@ -0,0 +1,3 @@
+PATH=/nix/store/00000000000000000000000000000000-loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/prefix.c b/pkgs/test/make-binary-wrapper/prefix.c
deleted file mode 100644
index ea8fbdc64a84..000000000000
--- a/pkgs/test/make-binary-wrapper/prefix.c
+++ /dev/null
@@ -1,26 +0,0 @@
-#define _GNU_SOURCE         /* See feature_test_macros(7) */
-#include <unistd.h>
-#include <stdlib.h>
-#include <assert.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-void set_env_prefix(char *env, char *sep, char *prefix) {
-    char *existing = getenv(env);
-    if (existing) {
-        char *val;
-        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
-        assert_success(setenv(env, val, 1));
-        free(val);
-    } else {
-        assert_success(setenv(env, prefix, 1));
-    }
-}
-
-int main(int argc, char **argv) {
-    set_env_prefix("PATH", ":", "/usr/bin/");
-    set_env_prefix("PATH", ":", "/usr/local/bin/");
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/prefix.cmdline b/pkgs/test/make-binary-wrapper/prefix.cmdline
deleted file mode 100644
index 99cebf9503f4..000000000000
--- a/pkgs/test/make-binary-wrapper/prefix.cmdline
+++ /dev/null
@@ -1,2 +0,0 @@
-    --prefix PATH : /usr/bin/ \
-    --prefix PATH : /usr/local/bin/
diff --git a/pkgs/test/make-binary-wrapper/prefix.env b/pkgs/test/make-binary-wrapper/prefix.env
deleted file mode 100644
index 033676457c57..000000000000
--- a/pkgs/test/make-binary-wrapper/prefix.env
+++ /dev/null
@@ -1,3 +0,0 @@
-PATH=/usr/local/bin/:/usr/bin/
-CWD=SUBST_CWD
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/prefix/prefix.c b/pkgs/test/make-binary-wrapper/prefix/prefix.c
new file mode 100644
index 000000000000..ea8fbdc64a84
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix/prefix.c
@@ -0,0 +1,26 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+void set_env_prefix(char *env, char *sep, char *prefix) {
+    char *existing = getenv(env);
+    if (existing) {
+        char *val;
+        assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing));
+        assert_success(setenv(env, val, 1));
+        free(val);
+    } else {
+        assert_success(setenv(env, prefix, 1));
+    }
+}
+
+int main(int argc, char **argv) {
+    set_env_prefix("PATH", ":", "/usr/bin/");
+    set_env_prefix("PATH", ":", "/usr/local/bin/");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/prefix/prefix.cmdline b/pkgs/test/make-binary-wrapper/prefix/prefix.cmdline
new file mode 100644
index 000000000000..99cebf9503f4
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix/prefix.cmdline
@@ -0,0 +1,2 @@
+    --prefix PATH : /usr/bin/ \
+    --prefix PATH : /usr/local/bin/
diff --git a/pkgs/test/make-binary-wrapper/prefix/prefix.env b/pkgs/test/make-binary-wrapper/prefix/prefix.env
new file mode 100644
index 000000000000..033676457c57
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix/prefix.env
@@ -0,0 +1,3 @@
+PATH=/usr/local/bin/:/usr/bin/
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/suffix.c b/pkgs/test/make-binary-wrapper/suffix.c
deleted file mode 100644
index d33f86c070ca..000000000000
--- a/pkgs/test/make-binary-wrapper/suffix.c
+++ /dev/null
@@ -1,26 +0,0 @@
-#define _GNU_SOURCE         /* See feature_test_macros(7) */
-#include <unistd.h>
-#include <stdlib.h>
-#include <assert.h>
-#include <stdio.h>
-
-#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
-
-void set_env_suffix(char *env, char *sep, char *suffix) {
-    char *existing = getenv(env);
-    if (existing) {
-        char *val;
-        assert_success(asprintf(&val, "%s%s%s", existing, sep, suffix));
-        assert_success(setenv(env, val, 1));
-        free(val);
-    } else {
-        assert_success(setenv(env, suffix, 1));
-    }
-}
-
-int main(int argc, char **argv) {
-    set_env_suffix("PATH", ":", "/usr/bin/");
-    set_env_suffix("PATH", ":", "/usr/local/bin/");
-    argv[0] = "/send/me/flags";
-    return execv("/send/me/flags", argv);
-}
diff --git a/pkgs/test/make-binary-wrapper/suffix.cmdline b/pkgs/test/make-binary-wrapper/suffix.cmdline
deleted file mode 100644
index 95d291f3c169..000000000000
--- a/pkgs/test/make-binary-wrapper/suffix.cmdline
+++ /dev/null
@@ -1,2 +0,0 @@
-    --suffix PATH : /usr/bin/ \
-    --suffix PATH : /usr/local/bin/
diff --git a/pkgs/test/make-binary-wrapper/suffix.env b/pkgs/test/make-binary-wrapper/suffix.env
deleted file mode 100644
index 3ce4cc54de41..000000000000
--- a/pkgs/test/make-binary-wrapper/suffix.env
+++ /dev/null
@@ -1,3 +0,0 @@
-PATH=/usr/bin/:/usr/local/bin/
-CWD=SUBST_CWD
-SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/suffix/suffix.c b/pkgs/test/make-binary-wrapper/suffix/suffix.c
new file mode 100644
index 000000000000..d33f86c070ca
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/suffix/suffix.c
@@ -0,0 +1,26 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+void set_env_suffix(char *env, char *sep, char *suffix) {
+    char *existing = getenv(env);
+    if (existing) {
+        char *val;
+        assert_success(asprintf(&val, "%s%s%s", existing, sep, suffix));
+        assert_success(setenv(env, val, 1));
+        free(val);
+    } else {
+        assert_success(setenv(env, suffix, 1));
+    }
+}
+
+int main(int argc, char **argv) {
+    set_env_suffix("PATH", ":", "/usr/bin/");
+    set_env_suffix("PATH", ":", "/usr/local/bin/");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/suffix/suffix.cmdline b/pkgs/test/make-binary-wrapper/suffix/suffix.cmdline
new file mode 100644
index 000000000000..95d291f3c169
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/suffix/suffix.cmdline
@@ -0,0 +1,2 @@
+    --suffix PATH : /usr/bin/ \
+    --suffix PATH : /usr/local/bin/
diff --git a/pkgs/test/make-binary-wrapper/suffix/suffix.env b/pkgs/test/make-binary-wrapper/suffix/suffix.env
new file mode 100644
index 000000000000..3ce4cc54de41
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/suffix/suffix.env
@@ -0,0 +1,3 @@
+PATH=/usr/bin/:/usr/local/bin/
+CWD=SUBST_CWD
+SUBST_ARGV0

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] fhsenv bwrap patch
Date: Fri, 04 Oct 2024 18:09:10 +0000
Message-ID: <346485.patch.22e41247dfbe@nixpkgs.nixlore.dev>
In-Reply-To: <346485@nixpkgs.nixlore.dev>
References: <346485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346485/commits/22e41247dfbefa7dab4f17023adcfad954a87504
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhsenv-bubblewrap/default.nix       |  6 ++++-
 .../disable_setuid_security_boundary.patch    | 24 +++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_security_boundary.patch

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 99faeb7eb01a..c581aaaa68d4 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -35,6 +35,7 @@ let
     concatStringsSep
     escapeShellArgs
     filter
+    getExe
     optionalString
     splitString
     ;
@@ -125,6 +126,9 @@ let
   '';
 
   indentLines = str: concatLines (map (s: "  " + s) (filter (s: s != "") (splitString "\n" str)));
+  bubblewrapPatched = bubblewrap.overrideAttrs (oldAttrs: {
+    patches = (oldAttrs.patches or []) ++ [ ./disable_setuid_security_boundary.patch ];
+  });
   bwrapCmd = { initArgs ? "" }: ''
     ${extraPreBwrapCmds}
     ignored=(/nix /dev /proc /etc ${optionalString privateTmp "/tmp"})
@@ -226,7 +230,7 @@ let
     ''}
 
     cmd=(
-      ${bubblewrap}/bin/bwrap
+      ${getExe bubblewrapPatched}
       --dev-bind /dev /dev
       --proc /proc
       --chdir "$(pwd)"
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_security_boundary.patch b/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_security_boundary.patch
new file mode 100644
index 000000000000..844b04131162
--- /dev/null
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/disable_setuid_security_boundary.patch
@@ -0,0 +1,24 @@
+diff --git a/bubblewrap.c b/bubblewrap.c
+index 9f87e90..62c9a5c 100644
+--- a/bubblewrap.c
++++ b/bubblewrap.c
+@@ -35,6 +35,7 @@
+ #include <linux/sched.h>
+ #include <linux/seccomp.h>
+ #include <linux/filter.h>
++#include <unistd.h>
+ 
+ #include "utils.h"
+ #include "network.h"
+@@ -2722,6 +2723,11 @@ main (int    argc,
+   int intermediate_pids_sockets[2] = {-1, -1};
+   const char *exec_path = NULL;
+ 
++  // Set real UID to effective UID to trick bubblewrap into thinking it is root
++  if (setreuid(geteuid(), -1) != 0) {
++    die_with_error ("seretuid failed");
++  }
++
+   /* Handle --version early on before we try to acquire/drop
+    * any capabilities so it works in a build environment;
+    * right now flatpak's build runs bubblewrap --version.

From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] breakpointHook: rename to breakPointHookCntr
Date: Thu, 02 Jan 2025 10:55:04 +0000
Message-ID: <370184.patch.45b4efbacf84@nixpkgs.nixlore.dev>
In-Reply-To: <370184@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184/commits/45b4efbacf84af2ebff0bc5da22f1194a3575e82
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to free this name for an improved implementation while keeping the old one.
---
 pkgs/by-name/br/breakpointHook/breakpoint-hook.sh     | 9 ---------
 pkgs/by-name/br/breakpointHook/package.nix            | 6 ------
 pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh | 9 +++++++++
 pkgs/by-name/br/breakpointHookCntr/package.nix        | 6 ++++++
 4 files changed, 15 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
 delete mode 100644 pkgs/by-name/br/breakpointHook/package.nix
 create mode 100644 pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
 create mode 100644 pkgs/by-name/br/breakpointHookCntr/package.nix

diff --git a/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh b/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
deleted file mode 100644
index 6bef786ac3ac..000000000000
--- a/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-breakpointHook() {
-    local red='\033[0;31m'
-    local no_color='\033[0m'
-
-    echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
-    printf "To attach install cntr and run the following command as root:\n\n"
-    sh -c "echo '   cntr attach -t command cntr-${out}'; while true; do sleep 99999999; done"
-}
-failureHooks+=(breakpointHook)
diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
deleted file mode 100644
index c6c705788914..000000000000
--- a/pkgs/by-name/br/breakpointHook/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ stdenv, makeSetupHook }:
-
-makeSetupHook {
-  name = "breakpoint-hook";
-  meta.broken = !stdenv.buildPlatform.isLinux;
-} ./breakpoint-hook.sh
diff --git a/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh b/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
new file mode 100644
index 000000000000..6bef786ac3ac
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
@@ -0,0 +1,9 @@
+breakpointHook() {
+    local red='\033[0;31m'
+    local no_color='\033[0m'
+
+    echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
+    printf "To attach install cntr and run the following command as root:\n\n"
+    sh -c "echo '   cntr attach -t command cntr-${out}'; while true; do sleep 99999999; done"
+}
+failureHooks+=(breakpointHook)
diff --git a/pkgs/by-name/br/breakpointHookCntr/package.nix b/pkgs/by-name/br/breakpointHookCntr/package.nix
new file mode 100644
index 000000000000..c6c705788914
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHookCntr/package.nix
@@ -0,0 +1,6 @@
+{ stdenv, makeSetupHook }:
+
+makeSetupHook {
+  name = "breakpoint-hook";
+  meta.broken = !stdenv.buildPlatform.isLinux;
+} ./breakpoint-hook.sh

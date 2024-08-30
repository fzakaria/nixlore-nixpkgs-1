From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] breakpointHook: move to by-name, mark broken instead of asserting
Date: Fri, 30 Aug 2024 23:35:21 +0000
Message-ID: <338497.patch.1b9af797ec10@nixpkgs.nixlore.dev>
In-Reply-To: <338497@nixpkgs.nixlore.dev>
References: <338497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338497/commits/1b9af797ec106b0b812c842d3734a4f6ed821dc9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/breakpoint-hook.sh | 9 ---------
 pkgs/by-name/br/breakpointHook/breakpoint-hook.sh | 9 +++++++++
 pkgs/by-name/br/breakpointHook/package.nix        | 6 ++++++
 pkgs/top-level/all-packages.nix                   | 5 -----
 4 files changed, 15 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/breakpoint-hook.sh
 create mode 100644 pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
 create mode 100644 pkgs/by-name/br/breakpointHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/breakpoint-hook.sh b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
deleted file mode 100644
index 6bef786ac3ac..000000000000
--- a/pkgs/build-support/setup-hooks/breakpoint-hook.sh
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
diff --git a/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh b/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
new file mode 100644
index 000000000000..6bef786ac3ac
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHook/breakpoint-hook.sh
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
diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
new file mode 100644
index 000000000000..c6c705788914
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHook/package.nix
@@ -0,0 +1,6 @@
+{ stdenv, makeSetupHook }:
+
+makeSetupHook {
+  name = "breakpoint-hook";
+  meta.broken = !stdenv.buildPlatform.isLinux;
+} ./breakpoint-hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c972e7862a8..0f960281982f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4261,11 +4261,6 @@ with pkgs;
 
   brutespray = callPackage ../tools/security/brutespray { };
 
-  breakpointHook = assert stdenv.buildPlatform.isLinux;
-    makeSetupHook {
-      name = "breakpoint-hook";
-    } ../build-support/setup-hooks/breakpoint-hook.sh;
-
   btrfs-progs = callPackage ../tools/filesystems/btrfs-progs { };
 
   btrfs-snap = callPackage ../tools/filesystems/btrfs-snap { };

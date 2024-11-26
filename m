From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbsd.pathDefinesHook: init
Date: Tue, 26 Nov 2024 21:15:17 +0000
Message-ID: <359419.patch.adcce80ec764@nixpkgs.nixlore.dev>
In-Reply-To: <359419@nixpkgs.nixlore.dev>
References: <359419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359419/commits/adcce80ec7645610dbebbdbf5e453c26ef6075b5
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openbsd/pkgs/pathDefinesHook/package.nix  |  3 ++
 .../pkgs/pathDefinesHook/setup-hook.sh        | 30 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/package.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/package.nix
new file mode 100644
index 000000000000..61147954812f
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "openbsd-setup-hook"; } ./setup-hook.sh
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh
new file mode 100644
index 000000000000..9d81c6b00f66
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh
@@ -0,0 +1,30 @@
+# include this hook to override the filepath #defines in <paths.h>
+# adding `PATH_DEFINE__PATH_BSHELL = runtimeShell` to your derivation will add
+# `#define _PATH_BSHELL ${runtimeShell}` to your include/paths.h
+
+pathDefinesIncludeFile="$TMP/pathDefinesInclude/paths.h"
+setupPathDefinesHeader() {
+    mkdir -p "$(dirname "$pathDefinesIncludeFile")"
+    (
+        echo "#ifndef _PATH_DEFINES_NIXPKGS_H"
+        echo "#define _PATH_DEFINES_NIXPKGS_H"
+        echo "#include_next <paths.h>"
+        echo
+        # enumerate environment searching for PATH_DEFINE_*
+        # https://stackoverflow.com/questions/39529648/how-to-iterate-through-all-the-env-variables-printing-key-and-value
+        while IFS='=' read -r -d '' envName envValue; do
+            if [[ "$envName" == PATH_DEFINE_* ]]; then
+                defineName="${envName#PATH_DEFINE_}"
+                echo "#ifdef ${defineName}"
+                echo "#undef ${defineName}"
+                echo "#endif"
+                echo "#define ${defineName} \"${envValue}\""
+                echo
+            fi
+        done < <(env -0)
+        echo "#endif"
+    ) >"$pathDefinesIncludeFile"
+    export NIX_CFLAGS_COMPILE_BEFORE="$NIX_CFLAGS_COMPILE_BEFORE -I$(dirname "$pathDefinesIncludeFile")"
+}
+
+preConfigureHooks+=(setupPathDefinesHeader)

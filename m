From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] build-support: add `addBinToPathHook` hook
Date: Wed, 18 Dec 2024 17:06:00 +0000
Message-ID: <366231.patch.c567ce1c7e36@nixpkgs.nixlore.dev>
In-Reply-To: <366231@nixpkgs.nixlore.dev>
References: <366231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366231/commits/c567ce1c7e3679b30e6b832ca655f27733685572
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/add-bin-to-path.sh | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   |  7 +++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/add-bin-to-path.sh

diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
new file mode 100644
index 000000000000..308c2706fd05
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
@@ -0,0 +1,15 @@
+# shellcheck shell=bash
+# This setup hook add $out/bin to the PATH environment variable.
+
+export PATH
+
+addBinToPath () {
+    # shellcheck disable=SC2154
+    if [ -d "$out/bin" ]; then
+        PATH="$out/bin:$PATH"
+        export PATH
+    fi
+}
+
+# shellcheck disable=SC2154
+addEnvHooks "$targetOffset" addBinToPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86c329e9a1b4..65f7d8f0fed5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -163,6 +163,13 @@ with pkgs;
 
   __flattenIncludeHackHook = callPackage ../build-support/setup-hooks/flatten-include-hack { };
 
+  addBinToPathHook = callPackage (
+    { makeSetupHook }:
+    makeSetupHook {
+      name = "add-bin-to-path-hook";
+    } ../build-support/setup-hooks/add-bin-to-path.sh
+  ) { };
+
   autoreconfHook = callPackage (
     { makeSetupHook, autoconf, automake, gettext, libtool }:
     makeSetupHook {

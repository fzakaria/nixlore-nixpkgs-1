From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] headlessDisplayHook: init
Date: Sat, 17 May 2025 12:10:11 +0000
Message-ID: <407910.patch.f1c7e347eefb@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/f1c7e347eefb9721bca91dfec4785aea4bca276d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../headless-display-hook.sh                  | 10 +++++++++
 .../he/headlessDisplayHook/package.nix        | 22 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh
 create mode 100644 pkgs/by-name/he/headlessDisplayHook/package.nix

diff --git a/pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh b/pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh
new file mode 100644
index 000000000000..618911b20bd7
--- /dev/null
+++ b/pkgs/by-name/he/headlessDisplayHook/headless-display-hook.sh
@@ -0,0 +1,10 @@
+appendToVar prePhases setupHeadlessDisplay
+
+setupHeadlessDisplay() {
+  export FONTCONFIG_FILE=@fontconfig_file@
+  export XDG_RUNTIME_DIR=$(mktemp -d)
+  export XDG_CACHE_HOME=$(mktemp -d)
+  export LD_LIBRARY_PATH="@ld_library_path@:${LD_LIBRARY_PATH:-}"
+  Xvfb :99 -screen 0 800x600x24 >/dev/null 2>&1 &
+  export DISPLAY=:99
+}
diff --git a/pkgs/by-name/he/headlessDisplayHook/package.nix b/pkgs/by-name/he/headlessDisplayHook/package.nix
new file mode 100644
index 000000000000..394928adfccb
--- /dev/null
+++ b/pkgs/by-name/he/headlessDisplayHook/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  xvfb,
+  fontconfig,
+  mesa,
+}:
+if stdenv.hostPlatform.isLinux then
+  makeSetupHook {
+    name = "headlessDisplayHook";
+    propagatedBuildInputs = [
+      xvfb
+      mesa.llvmpipeHook
+    ];
+    substitutions = {
+      fontconfig_file = "${fontconfig.out}/etc/fonts/fonts.conf";
+      ld_library_path = lib.makeLibraryPath [ mesa ];
+    };
+  } ./headless-display-hook.sh
+else
+  null

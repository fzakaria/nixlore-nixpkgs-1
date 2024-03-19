From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autoAddDriverRunpathHook: init
Date: Tue, 19 Mar 2024 06:08:43 +0000
Message-ID: <297106.patch.7a6ad67bef66@nixpkgs.nixlore.dev>
In-Reply-To: <297106@nixpkgs.nixlore.dev>
References: <297106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297106/commits/7a6ad67bef6684c686c0c2141a90ebfecb1b5974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-add-driver-runpath-hook.sh           | 34 +++++++++++++++++++
 .../auto-add-driver-runpath-hook/default.nix  |  6 ++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/build-support/auto-add-driver-runpath-hook/auto-add-driver-runpath-hook.sh
 create mode 100644 pkgs/build-support/auto-add-driver-runpath-hook/default.nix

diff --git a/pkgs/build-support/auto-add-driver-runpath-hook/auto-add-driver-runpath-hook.sh b/pkgs/build-support/auto-add-driver-runpath-hook/auto-add-driver-runpath-hook.sh
new file mode 100644
index 000000000000..41f77ba98c4e
--- /dev/null
+++ b/pkgs/build-support/auto-add-driver-runpath-hook/auto-add-driver-runpath-hook.sh
@@ -0,0 +1,34 @@
+# shellcheck shell=bash
+# Run addDriverRunpath on all dynamically linked, ELF files
+echo "Sourcing auto-add-driver-runpath-hook"
+
+elfHasDynamicSection() {
+    patchelf --print-rpath "$1" >& /dev/null
+}
+
+autoAddDriverRunpathPhase() (
+  local outputPaths
+  mapfile -t outputPaths < <(for o in $(getAllOutputNames); do echo "${!o}"; done)
+  find "${outputPaths[@]}" -type f -print0  | while IFS= read -rd "" f; do
+    if isELF "$f"; then
+      # patchelf returns an error on statically linked ELF files
+      if elfHasDynamicSection "$f" ; then
+        echo "autoAddDriverRunpathHook: patching $f"
+        addDriverRunpath "$f"
+      elif (( "${NIX_DEBUG:-0}" >= 1 )) ; then
+        echo "autoAddDriverRunpathHook: skipping a statically-linked ELF file $f"
+      fi
+    fi
+  done
+)
+
+# Emit warning during build that this has been renamed
+if [ -n "${dontUseAutoAddOpenGLRunpath-}" ]; then
+    echo "dontUseAutoAddOpenGLRunpath has been deprecated, please use dontUseAutoAddDriverRunpath instead"
+fi
+
+# Respect old toggle value to allow for people to gracefully transition
+if [ -z "${dontUseAutoAddDriverRunpath-}" -a -z "${dontUseAutoAddOpenGLRunpath-}" ]; then
+  echo "Using autoAddDriverRunpathPhase"
+  postFixupHooks+=(autoAddDriverRunpathPhase)
+fi
diff --git a/pkgs/build-support/auto-add-driver-runpath-hook/default.nix b/pkgs/build-support/auto-add-driver-runpath-hook/default.nix
new file mode 100644
index 000000000000..8a057569796c
--- /dev/null
+++ b/pkgs/build-support/auto-add-driver-runpath-hook/default.nix
@@ -0,0 +1,6 @@
+{ addDriverRunpath, makeSetupHook }:
+
+makeSetupHook {
+  name = "auto-add-driver-runpath-hook";
+  propagatedBuildInputs = [ addDriverRunpath ];
+} ./auto-add-driver-runpath-hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5acedb801dbe..4f53be06b3b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -232,6 +232,8 @@ with pkgs;
   # many more scenarios than just opengl now.
   addDriverRunpath = callPackage ../build-support/add-driver-runpath { };
 
+  autoAddDriverRunpathHook = callPackage ../build-support/auto-add-driver-runpath-hook/default.nix { };
+
   # addOpenGLRunpath should be added to aliases.nix after the 24.05 branch-off.
   # Post 24.11 branch-off, this should throw an error in aliases.nix.
   addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };

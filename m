From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cc-wrapper: wrap gcc-nm
Date: Fri, 18 Apr 2025 05:15:26 +0000
Message-ID: <399656.patch.7af4ba8b8e07@nixpkgs.nixlore.dev>
In-Reply-To: <399656@nixpkgs.nixlore.dev>
References: <399656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399656/commits/7af4ba8b8e07dbd31b44ff7bea0dde08c7bd0a0b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                          | 9 +++++++++
 pkgs/build-support/cc-wrapper/bintools-wrapper.sh | 9 +++++++++
 pkgs/build-support/cc-wrapper/default.nix         | 5 +++++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/build-support/cc-wrapper/bintools-wrapper.sh

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index de33fce3e8eb..826c5c5ffa1c 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -84,6 +84,15 @@ rec {
     useLLVM = true;
   };
 
+  aarch64-linux-gnu-neoverse-n1 = {
+    config = "aarch64-unknown-linux-gnu";
+    gcc = {
+      arch = "armv8-a";
+      tune = "neoverse-n1";
+    };
+    useLLVM = true;
+  };
+
   pogoplug4 = {
     config = "armv5tel-unknown-linux-gnueabi";
   } // platforms.pogoplug4;
diff --git a/pkgs/build-support/cc-wrapper/bintools-wrapper.sh b/pkgs/build-support/cc-wrapper/bintools-wrapper.sh
new file mode 100644
index 000000000000..c41a861c379c
--- /dev/null
+++ b/pkgs/build-support/cc-wrapper/bintools-wrapper.sh
@@ -0,0 +1,9 @@
+#! @shell@
+set -eu -o pipefail +o posix
+shopt -s nullglob
+
+if (( "${NIX_DEBUG:-0}" >= 7 )); then
+    set -x
+fi
+
+exec @prog@ --plugin @plugin@ $@
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index c87be97dc9a7..96c572c3dcc1 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -490,6 +490,11 @@ stdenvNoCC.mkDerivation {
       elif [ -e $ccPath/cpp ]; then
         wrap ${targetPrefix}cpp $wrapper $ccPath/cpp
       fi
+
+      if [ -e $ccPath/${targetPrefix}gcc-nm ]; then
+        export plugin="${cc}/libexec/gcc/${targetPlatform.config}/14.2.1/liblto_plugin.so"
+        wrap ${targetPrefix}gcc-nm ${./bintools-wrapper.sh} $ccPath/${targetPrefix}gcc-nm
+      fi
     ''
 
     # No need to wrap gnat, gnatkr, gnatname or gnatprep; we can just symlink them in

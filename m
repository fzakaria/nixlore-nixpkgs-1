From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.bintuils: Hack ranlib to ignore `-t`
Date: Tue, 26 Nov 2024 20:11:31 +0000
Message-ID: <359391.patch.70c2f444e35d@nixpkgs.nixlore.dev>
In-Reply-To: <359391@nixpkgs.nixlore.dev>
References: <359391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359391/commits/70c2f444e35d0909e334a6e2be27bd4fead81e44
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old versions of libtool for OpenBSD insist on adding the `-t` flag to
ranlib, which updates the timestamp. llvm-ranlib does not support `-t`
and as no plans to do so [1], since it makes builds less reproducable.
OpenBSD upstream deals with this by patching ranlib to ignore the `-t`
flag [2].

Instead of writing patches for all LLVM versions or re-running `autoreconf`
on all packages that use libtool, we can wrap ranlib to ignore the flag.

[1]: https://github.com/llvm/llvm-project/issues/57129
[2]: https://github.com/openbsd/src/commit/d00990cc11fce25520b9dde416bb8cf50990e992
---
 pkgs/build-support/bintools-wrapper/default.nix  | 12 ++++++++++++
 .../bintools-wrapper/llvm-ranlib-wrapper.sh      | 16 ++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/build-support/bintools-wrapper/llvm-ranlib-wrapper.sh

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 736494b5ee55..3ead71ebb698 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -382,6 +382,18 @@ stdenvNoCC.mkDerivation {
       substituteAll ${./add-darwin-ldflags-before.sh} $out/nix-support/add-local-ldflags-before.sh
     ''
 
+    ##
+    ## LLVM ranlab lacks -t option that libtool expects. We can just
+    ## skip it
+    ##
+
+    + optionalString (isLLVM && targetPlatform.isOpenBSD) ''
+      rm $out/bin/${targetPrefix}ranlib
+      wrap \
+        ${targetPrefix}ranlib ${./llvm-ranlib-wrapper.sh} \
+        "${bintools_bin}/bin/${targetPrefix}ranlib"
+    ''
+
     ##
     ## Extra custom steps
     ##
diff --git a/pkgs/build-support/bintools-wrapper/llvm-ranlib-wrapper.sh b/pkgs/build-support/bintools-wrapper/llvm-ranlib-wrapper.sh
new file mode 100644
index 000000000000..730424ce92e2
--- /dev/null
+++ b/pkgs/build-support/bintools-wrapper/llvm-ranlib-wrapper.sh
@@ -0,0 +1,16 @@
+#! @shell@
+# shellcheck shell=bash
+
+args=()
+for p in "$@"; do
+    case "$p" in
+        -t)
+            # Skip, LLVM ranlib doesn't support
+            ;;
+        *)
+            args+=("$p")
+            ;;
+    esac
+done
+
+@prog@ "${args[@]}"

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qemu: patch out calls to `Rez(1)` and `SetFile(1)`
Date: Sun, 20 Apr 2025 22:20:58 +0000
Message-ID: <400406.patch.ed8925fc509a@nixpkgs.nixlore.dev>
In-Reply-To: <400406@nixpkgs.nixlore.dev>
References: <400406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400406/commits/ed8925fc509a703a5799c97dbdd89ce0c8ac86b8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only remaining user of the `darwin.stubs.*` packages.
---
 pkgs/applications/virtualization/qemu/default.nix  | 11 +++++++----
 .../virtualization/qemu/skip-macos-icon.patch      | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                    |  1 -
 3 files changed, 21 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/virtualization/qemu/skip-macos-icon.patch

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 7c9d5c30312a..68399723ade7 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -33,8 +33,6 @@
   libslirp,
   apple-sdk_13,
   darwinMinVersionHook,
-  rez,
-  setfile,
   guestAgentSupport ?
     (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !minimal,
   numaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32 && !minimal,
@@ -179,8 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals hexagonSupport [ glib ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       sigtool
-      rez
-      setfile
     ]
     ++ lib.optionals (!userOnly) [ dtc ];
 
@@ -263,6 +259,13 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./fix-qemu-ga.patch
 
+    # On macOS, QEMU uses `Rez(1)` and `SetFile(1)` to attach its icon
+    # to the binary. Unfortunately, those commands are proprietary,
+    # deprecated since Xcode 6, and operate on resource forks, which
+    # these days are stored in extended attributes, which aren’t
+    # supported in the Nix store. So we patch out the calls.
+    ./skip-macos-icon.patch
+
     # Workaround for upstream issue with nested virtualisation: https://gitlab.com/qemu-project/qemu/-/issues/1008
     (fetchpatch {
       url = "https://gitlab.com/qemu-project/qemu/-/commit/3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff";
diff --git a/pkgs/applications/virtualization/qemu/skip-macos-icon.patch b/pkgs/applications/virtualization/qemu/skip-macos-icon.patch
new file mode 100644
index 000000000000..4f6f3a9a9e4a
--- /dev/null
+++ b/pkgs/applications/virtualization/qemu/skip-macos-icon.patch
@@ -0,0 +1,14 @@
+diff --git a/scripts/entitlement.sh b/scripts/entitlement.sh
+index 0f412949ec..23f56d083a 100755
+--- a/scripts/entitlement.sh
++++ b/scripts/entitlement.sh
+@@ -25,9 +25,5 @@
+   codesign --entitlements "$ENTITLEMENT" --force -s - "$SRC"
+ fi
+ 
+-# Add the QEMU icon to the binary on Mac OS
+-Rez -append "$ICON" -o "$SRC"
+-SetFile -a C "$SRC"
+-
+ mv -f "$SRC" "$DST"
+ trap '' exit
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 707126c1a872..f90e43fdee32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14735,7 +14735,6 @@ with pkgs;
   eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
 
   qemu = callPackage ../applications/virtualization/qemu {
-    inherit (darwin.stubs) rez setfile;
     inherit (darwin) sigtool;
   };
 

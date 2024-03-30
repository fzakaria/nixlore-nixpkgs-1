From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxcfs: 5.0.4 -> 6.0.0
Date: Sat, 30 Mar 2024 02:43:58 +0000
Message-ID: <300151.patch.811965cd34f8@nixpkgs.nixlore.dev>
In-Reply-To: <300151@nixpkgs.nixlore.dev>
References: <300151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300151/commits/811965cd34f8878e6ad555a0c51ba73881c3acdf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxcfs/no-spec.patch          | 24 ++++++++++++++++
 pkgs/by-name/lx/lxcfs/package.nix            | 13 ++++-----
 pkgs/by-name/lx/lxcfs/pidfd.patch            | 29 ++++++++++++++++++++
 pkgs/by-name/lx/lxcfs/skip-init.patch        | 12 ++++++++
 pkgs/os-specific/linux/lxcfs/no-spec.patch   | 24 ----------------
 pkgs/os-specific/linux/lxcfs/pidfd.patch     | 29 --------------------
 pkgs/os-specific/linux/lxcfs/skip-init.patch | 12 --------
 pkgs/top-level/all-packages.nix              |  1 -
 8 files changed, 71 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxcfs/no-spec.patch
 create mode 100644 pkgs/by-name/lx/lxcfs/pidfd.patch
 create mode 100644 pkgs/by-name/lx/lxcfs/skip-init.patch
 delete mode 100644 pkgs/os-specific/linux/lxcfs/no-spec.patch
 delete mode 100644 pkgs/os-specific/linux/lxcfs/pidfd.patch
 delete mode 100644 pkgs/os-specific/linux/lxcfs/skip-init.patch

diff --git a/pkgs/by-name/lx/lxcfs/no-spec.patch b/pkgs/by-name/lx/lxcfs/no-spec.patch
new file mode 100644
index 000000000000..ead4bfcf80f7
--- /dev/null
+++ b/pkgs/by-name/lx/lxcfs/no-spec.patch
@@ -0,0 +1,24 @@
+diff --git a/meson.build b/meson.build
+index a0289ad..93fc61a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -253,19 +253,6 @@ if want_tests == true
+         c_args: '-DRELOADTEST -DDEBUG')
+ endif
+ 
+-# RPM spec.
+-lxcfs_spec = custom_target(
+-    'lxcfs.spec',
+-    build_by_default: true,
+-    input: 'lxcfs.spec.in',
+-    output: 'lxcfs.spec',
+-    command: [
+-        meson_render_jinja2,
+-        config_h,
+-        '@INPUT@',
+-        '@OUTPUT@',
+-    ])
+-
+ # Man pages
+ if want_docs == true
+     help2man = find_program('help2man')
diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
index 07dec2a8dc8f..67562ddc7baa 100644
--- a/pkgs/by-name/lx/lxcfs/package.nix
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   meson,
   ninja,
+  nix-update-script,
   nixosTests,
   pkg-config,
   python3,
@@ -15,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxcfs";
-  version = "5.0.4";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "lxcfs";
-    rev = "lxcfs-${version}";
-    sha256 = "sha256-vusxbFV7cnQVBOOo7E+fSyaE63f5QiE2xZhYavc8jJU=";
+    rev = "v${version}";
+    sha256 = "sha256-Mx2ZTul3hUEL9SloYSOh+MGoc2QmZg88MTsfIOvaIZU=";
   };
 
   patches = [
@@ -35,7 +36,6 @@ stdenv.mkDerivation rec {
     ./pidfd.patch
   ];
 
-
   nativeBuildInputs = [
     meson
     help2man
@@ -60,14 +60,13 @@ stdenv.mkDerivation rec {
     patchelf --set-rpath "$(patchelf --print-rpath "$out/bin/lxcfs"):$out/lib" "$out/bin/lxcfs"
   '';
 
-  passthru.tests = {
-    incus-container-old-init = nixosTests.incus.container-old-init;
-    incus-container-new-init = nixosTests.incus.container-new-init;
   passthru = {
     tests = {
       incus-container-legacy-init = nixosTests.incus.container-legacy-init;
       incus-container-systemd-init = nixosTests.incus.container-systemd-init;
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/lx/lxcfs/pidfd.patch b/pkgs/by-name/lx/lxcfs/pidfd.patch
new file mode 100644
index 000000000000..3d9b6faa57f9
--- /dev/null
+++ b/pkgs/by-name/lx/lxcfs/pidfd.patch
@@ -0,0 +1,29 @@
+diff --git a/meson.build b/meson.build
+index a0289ad..211b01b 100644
+--- a/meson.build
++++ b/meson.build
+@@ -134,11 +134,13 @@ foreach ident: [
+      '''#include <stdlib.h>
+         #include <unistd.h>
+         #include <signal.h>
++        #include <sys/pidfd.h>
+         #include <sys/wait.h>'''],
+     ['pidfd_open',
+      '''#include <stdlib.h>
+         #include <unistd.h>
+         #include <signal.h>
++        #include <sys/pidfd.h>
+         #include <sys/wait.h>'''],
+ ]
+     have = cc.has_function(ident[0], prefix: ident[1], args: '-D_GNU_SOURCE')
+diff --git a/src/bindings.c b/src/bindings.c
+index 13259c1..e760330 100644
+--- a/src/bindings.c
++++ b/src/bindings.c
+@@ -1,5 +1,6 @@
+ /* SPDX-License-Identifier: LGPL-2.1+ */
+ 
++#include <sys/pidfd.h>
+ #include "config.h"
+ 
+ #include <dirent.h>
diff --git a/pkgs/by-name/lx/lxcfs/skip-init.patch b/pkgs/by-name/lx/lxcfs/skip-init.patch
new file mode 100644
index 000000000000..6e7cdc90d706
--- /dev/null
+++ b/pkgs/by-name/lx/lxcfs/skip-init.patch
@@ -0,0 +1,12 @@
+diff --git a/meson.build b/meson.build
+index a0289ad..10c0a28 100644
+--- a/meson.build
++++ b/meson.build
+@@ -285,7 +285,6 @@ endif
+ 
+ 
+ # Include sub-directories.
+-subdir('config/init')
+ subdir('share')
+ subdir('tests')
+ 
diff --git a/pkgs/os-specific/linux/lxcfs/no-spec.patch b/pkgs/os-specific/linux/lxcfs/no-spec.patch
deleted file mode 100644
index ead4bfcf80f7..000000000000
--- a/pkgs/os-specific/linux/lxcfs/no-spec.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/meson.build b/meson.build
-index a0289ad..93fc61a 100644
---- a/meson.build
-+++ b/meson.build
-@@ -253,19 +253,6 @@ if want_tests == true
-         c_args: '-DRELOADTEST -DDEBUG')
- endif
- 
--# RPM spec.
--lxcfs_spec = custom_target(
--    'lxcfs.spec',
--    build_by_default: true,
--    input: 'lxcfs.spec.in',
--    output: 'lxcfs.spec',
--    command: [
--        meson_render_jinja2,
--        config_h,
--        '@INPUT@',
--        '@OUTPUT@',
--    ])
--
- # Man pages
- if want_docs == true
-     help2man = find_program('help2man')
diff --git a/pkgs/os-specific/linux/lxcfs/pidfd.patch b/pkgs/os-specific/linux/lxcfs/pidfd.patch
deleted file mode 100644
index 3d9b6faa57f9..000000000000
--- a/pkgs/os-specific/linux/lxcfs/pidfd.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/meson.build b/meson.build
-index a0289ad..211b01b 100644
---- a/meson.build
-+++ b/meson.build
-@@ -134,11 +134,13 @@ foreach ident: [
-      '''#include <stdlib.h>
-         #include <unistd.h>
-         #include <signal.h>
-+        #include <sys/pidfd.h>
-         #include <sys/wait.h>'''],
-     ['pidfd_open',
-      '''#include <stdlib.h>
-         #include <unistd.h>
-         #include <signal.h>
-+        #include <sys/pidfd.h>
-         #include <sys/wait.h>'''],
- ]
-     have = cc.has_function(ident[0], prefix: ident[1], args: '-D_GNU_SOURCE')
-diff --git a/src/bindings.c b/src/bindings.c
-index 13259c1..e760330 100644
---- a/src/bindings.c
-+++ b/src/bindings.c
-@@ -1,5 +1,6 @@
- /* SPDX-License-Identifier: LGPL-2.1+ */
- 
-+#include <sys/pidfd.h>
- #include "config.h"
- 
- #include <dirent.h>
diff --git a/pkgs/os-specific/linux/lxcfs/skip-init.patch b/pkgs/os-specific/linux/lxcfs/skip-init.patch
deleted file mode 100644
index 6e7cdc90d706..000000000000
--- a/pkgs/os-specific/linux/lxcfs/skip-init.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/meson.build b/meson.build
-index a0289ad..10c0a28 100644
---- a/meson.build
-+++ b/meson.build
-@@ -285,7 +285,6 @@ endif
- 
- 
- # Include sub-directories.
--subdir('config/init')
- subdir('share')
- subdir('tests')
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3bab087bf0a..d9e676750cdf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10587,7 +10587,6 @@ with pkgs;
   lwc = callPackage ../tools/misc/lwc { };
 
   lxc = callPackage ../os-specific/linux/lxc {  };
-  lxcfs = callPackage ../os-specific/linux/lxcfs { };
 
   lxd = callPackage ../tools/admin/lxd/wrapper.nix { };
   lxd-unwrapped = callPackage ../tools/admin/lxd {

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] afuse: fix darwin build
Date: Mon, 04 Nov 2024 22:59:22 +0000
Message-ID: <353727.patch.265c6a8046e3@nixpkgs.nixlore.dev>
In-Reply-To: <353727@nixpkgs.nixlore.dev>
References: <353727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353727/commits/265c6a8046e34560e7486c5ee37dc2bd5ff5e4d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/afuse/001-darwin-fdatasync.patch        | 15 +++++++++++++++
 pkgs/os-specific/linux/afuse/default.nix          |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/linux/afuse/001-darwin-fdatasync.patch

diff --git a/pkgs/os-specific/linux/afuse/001-darwin-fdatasync.patch b/pkgs/os-specific/linux/afuse/001-darwin-fdatasync.patch
new file mode 100644
index 000000000000..6a576c3a01a3
--- /dev/null
+++ b/pkgs/os-specific/linux/afuse/001-darwin-fdatasync.patch
@@ -0,0 +1,15 @@
+diff --git a/configure.ac b/configure.ac
+index ef07d70..2da26aa 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -27,9 +27,9 @@ if test "$have_fuse_opt_parse" = no; then
+ fi
+ AM_CONDITIONAL(FUSE_OPT_COMPAT, test "$have_fuse_opt_parse" = no)
+
+
+-AC_CHECK_FUNCS([setxattr fdatasync getline fgetln])
++AC_CHECK_FUNCS([setxattr getline fgetln])
+
+ AC_CONFIG_FILES([Makefile
+                  src/Makefile
+                  compat/Makefile])
diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
index 587f1305741f..f5d57ce67b1c 100644
--- a/pkgs/os-specific/linux/afuse/default.nix
+++ b/pkgs/os-specific/linux/afuse/default.nix
@@ -22,8 +22,11 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [ fuse ];
 
+  patches = [ ./001-darwin-fdatasync.patch ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Fix the build on macOS with macFUSE installed
     substituteInPlace configure.ac --replace \

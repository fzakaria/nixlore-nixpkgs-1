From: =?utf-8?q?B=C5=82a=C5=BCej_Sowa?= <bsowa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] schroot: fix boost includes
Date: Sun, 27 Oct 2024 22:03:19 +0000
Message-ID: <351765.patch.20a6873b04e8@nixpkgs.nixlore.dev>
In-Reply-To: <351765@nixpkgs.nixlore.dev>
References: <351765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351765/commits/20a6873b04e893d3be4dae842cebe87ab5425740
X-GitHub-Login: bjsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/schroot/fix-boost-includes.patch       | 37 +++++++++++++++++++
 pkgs/by-name/sc/schroot/package.nix           |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sc/schroot/fix-boost-includes.patch

diff --git a/pkgs/by-name/sc/schroot/fix-boost-includes.patch b/pkgs/by-name/sc/schroot/fix-boost-includes.patch
new file mode 100644
index 000000000000..f07fd0c68ed3
--- /dev/null
+++ b/pkgs/by-name/sc/schroot/fix-boost-includes.patch
@@ -0,0 +1,37 @@
+diff --git a/sbuild/sbuild-chroot-config.cc b/sbuild/sbuild-chroot-config.cc
+index 48f8edad..388e2cac 100644
+--- a/sbuild/sbuild-chroot-config.cc
++++ b/sbuild/sbuild-chroot-config.cc
+@@ -32,6 +32,7 @@
+ #include <cstring>
+ 
+ #include <boost/filesystem/operations.hpp>
++#include <boost/filesystem/directory.hpp>
+ 
+ #include <sys/types.h>
+ #include <sys/stat.h>
+diff --git a/sbuild/sbuild-run-parts.cc b/sbuild/sbuild-run-parts.cc
+index 23132601..48bd9d67 100644
+--- a/sbuild/sbuild-run-parts.cc
++++ b/sbuild/sbuild-run-parts.cc
+@@ -30,6 +30,7 @@
+ 
+ #include <boost/format.hpp>
+ #include <boost/filesystem/operations.hpp>
++#include <boost/filesystem/directory.hpp>
+ 
+ using boost::format;
+ using namespace sbuild;
+diff --git a/sbuild/sbuild-util.cc b/sbuild/sbuild-util.cc
+index b6af7e89..dde32b49 100644
+--- a/sbuild/sbuild-util.cc
++++ b/sbuild/sbuild-util.cc
+@@ -35,8 +35,6 @@
+ #include <time.h>
+ #endif
+ 
+-#include <boost/filesystem/convenience.hpp>
+-
+ using namespace sbuild;
+ 
+ namespace
diff --git a/pkgs/by-name/sc/schroot/package.nix b/pkgs/by-name/sc/schroot/package.nix
index a0e38b446bc6..ca012cc05f25 100644
--- a/pkgs/by-name/sc/schroot/package.nix
+++ b/pkgs/by-name/sc/schroot/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation {
     ./no-pam-service.patch
     ./no-default-config.patch
     ./fix-absolute-paths.patch
+    ./fix-boost-includes.patch
   ];
 
   nativeBuildInputs = [

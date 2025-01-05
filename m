From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.systems: add mlibc as a libc option
Date: Sun, 05 Jan 2025 09:47:47 +0000
Message-ID: <371092.patch.817bb9b09291@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/817bb9b092916d4a04c82bf827b0a0da3aa8335d
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also sets preLibcHeaders to mlibc-headers.
---
 lib/systems/default.nix         |  5 ++++-
 lib/systems/examples.nix        | 11 +++++++++++
 lib/systems/inspect.nix         |  3 +++
 lib/systems/parse.nix           |  1 +
 pkgs/top-level/all-packages.nix |  4 ++++
 5 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 5b37eb20a874..0511c712a701 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -185,6 +185,8 @@ let
             "relibc"
           else if final.isMusl then
             "musl"
+          else if final.isMlibc then
+            "mlibc"
           else if final.isPicolibc then
             "picolibc"
           else if final.isUClibc then
@@ -296,7 +298,8 @@ let
           (
             isAndroid
             || isGnu
-            || isMusl # Linux (allows multiple libcs)
+            || isMusl
+            || (isMlibc && isLinux) # Linux (allows multiple libcs)
             || isDarwin
             || isSunOS
             || isOpenBSD
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 88207cb845c1..9bebf0dca895 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -145,6 +145,10 @@ rec {
     config = "aarch64-unknown-linux-musl";
   };
 
+  aarch64-linux-mlibc = {
+    config = "aarch64-unknown-linux-mlibc";
+  };
+
   gnu64 = {
     config = "x86_64-unknown-linux-gnu";
   };
@@ -159,6 +163,13 @@ rec {
     config = "i686-unknown-linux-musl";
   };
 
+  x86_64-linux-mlibc = {
+    config = "x86_64-unknown-linux-mlibc";
+  };
+  i686-linux-mlibc = {
+    config = "i686-unknown-linux-mlibc";
+  };
+
   riscv64 = riscv "64";
   riscv32 = riscv "32";
 
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9455828b2f9f..38689029c1f9 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -435,6 +435,9 @@ rec {
         muslabin32
         muslabi64
       ];
+    isMlibc = {
+      abi = abis.mlibc;
+    };
     isPicolibc = {
       abi = abis.picolibc;
     };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 39539142cb8c..e038f7fbb91c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -743,6 +743,7 @@ rec {
     };
     musl = { };
 
+    mlibc = { };
     picolibc = { };
 
     uclibceabi = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 077c238a6511..5d790ae768f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5610,6 +5610,8 @@ with pkgs;
       netbsd.headers
     else if libc == "cygwin" then
       cygwin.newlib-cygwin-headers
+    else if libc == "mlibc" then
+      mlibc-headers
     else
       null;
 
@@ -5642,6 +5644,8 @@ with pkgs;
       newlib-nano
     else if libc == "musl" then
       musl
+    else if libc == "mlibc" then
+      mlibc
     else if libc == "msvcrt" then
       if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
     else if libc == "ucrt" then

From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {db48,libffi,pam,sharutils}: fix `pkgsLLVM` builds
Date: Fri, 24 Nov 2023 22:24:52 +0000
Message-ID: <269729.patch.770472fb0ddb@nixpkgs.nixlore.dev>
In-Reply-To: <269729@nixpkgs.nixlore.dev>
References: <269729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269729/commits/770472fb0ddbafbc83873ce24928f82d191db362
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fail with

`ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]`

To test, add a `lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform)` so there will be less rebuilds

`libffi` tests disabled on canExecute cross because

```
UNRESOLVED: libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O0 compilation failed to produce executable
Executing on host: x86_64-unknown-linux-musl-clang  ../../testsuite/libffi.bhaible/test-call.c   -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2  -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include -I../../testsuite/../include  -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include/.. -L/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../.libs  -lffi -lm  -o ./test-call.exe    (timeout = 300)
spawn -ignore SIGHUP x86_64-unknown-linux-musl-clang ../../testsuite/libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2 -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include -I../../testsuite/../include -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include/.. -L/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../.libs -lffi -lm -o ./test-call.exe
/nix/store/clang-16.0.6/bin/clang: Relink `/nix/store/libunwind-x86_64-unknown-linux-musl-16.0.6/lib/libunwind.so.1' with `/nix/store/glibc-2.38-27/lib/libc.so.6' for IFUNC symbol `memset'
/nix/store/musl-clang-wrapper-16.0.6/bin/x86_64-unknown-linux-musl-clang: line 261:  4349 Segmentation fault      (core dumped) /nix/store/clang-16.0.6/bin/clang "@$responseFile"
compiler exited with status 1
FAIL: libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2 (test for excess errors)
Excess errors:
/nix/store/clang-16.0.6/bin/clang: Relink `/nix/storelibunwind-x86_64-unknown-linux-musl-16.0.6/lib/libunwind.so.1' with `/nix/store/glibc-2.38-27/lib/libc.so.6' for IFUNC symbol `memset'
/nix/store/x86_64-unknown-linux-musl-clang-wrapper-16.0.6/bin/x86_64-unknown-linux-musl-clang: line 261:  4349 Segmentation fault      (core dumped) /nix/store/clang-16.0.6/bin/clang "@$responseFile"
```
---
 pkgs/development/libraries/db/db-4.8.nix      | 3 +++
 pkgs/development/libraries/libffi/default.nix | 6 +++++-
 pkgs/os-specific/linux/pam/default.nix        | 4 ++++
 pkgs/tools/archivers/sharutils/default.nix    | 4 ++++
 4 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
index 81705374381e..97693296aae0 100644
--- a/pkgs/development/libraries/db/db-4.8.nix
+++ b/pkgs/development/libraries/db/db-4.8.nix
@@ -11,4 +11,7 @@ import ./generic.nix (args // {
 
   drvArgs.hardeningDisable = [ "format" ];
   drvArgs.doCheck = false;
+  drvArgs.env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
 })
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 5bfa335314fe..a479508438c2 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -3,7 +3,7 @@
 
   # test suite depends on dejagnu which cannot be used during bootstrapping
   # dejagnu also requires tcl which can't be built statically at the moment
-, doCheck ? !(stdenv.hostPlatform.isStatic)
+, doCheck ? (!(stdenv.hostPlatform.isStatic) && stdenv.hostPlatform == stdenv.buildPlatform)
 , dejagnu
 , nix-update-script
 }:
@@ -52,6 +52,10 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   meta = with lib; {
     description = "A foreign function call interface library";
     longDescription = ''
diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index a35f40be5955..6d6025b43dd8 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation rec {
     "SCONFIGDIR=${placeholder "out"}/etc/security"
   ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   doCheck = false; # fails
 
   passthru.tests = {
diff --git a/pkgs/tools/archivers/sharutils/default.nix b/pkgs/tools/archivers/sharutils/default.nix
index c504ed8f16e1..168b2e151977 100644
--- a/pkgs/tools/archivers/sharutils/default.nix
+++ b/pkgs/tools/archivers/sharutils/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
       substituteInPlace intl/Makefile.in --replace "AR = ar" ""
     '';
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   doCheck = true;
 
   meta = with lib; {

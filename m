From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ponyc: adjust for new Darwin SDK pattern
Date: Mon, 21 Apr 2025 00:05:04 +0000
Message-ID: <400424.patch.9ae19902e0c8@nixpkgs.nixlore.dev>
In-Reply-To: <400424@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424/commits/9ae19902e0c87b38277da3feba043e9245c7341b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still a remaining warning:

    ld: warning: object file (/nix/store/mn46c4sb8qcjmw6iy1dh9rivk8i8kg5d-ponyc-0.58.6/lib/pony/0.58.6/lib/native/libponyrt.a(except_try_catch.o)) was built for newer macOS version (15.0) than being linked (13.0)

but I suspect that might have to do with our toolchain’s target
triple or something and anyway I’ve spent more time on this than
I wanted to already. The package was broken beforehand so this is
an improvement.
---
 pkgs/development/compilers/ponyc/default.nix  | 26 ++++++++++++-------
 .../compilers/ponyc/fix-darwin-build.patch    | 15 ++++-------
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index a78cd863dabd..e48107685d3e 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -2,8 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  apple-sdk_13,
   cmake,
   coreutils,
+  darwinMinVersionHook,
   libxml2,
   lto ? true,
   makeWrapper,
@@ -17,7 +19,6 @@
   which,
   z3,
   cctools,
-  darwin,
 }:
 
 stdenv.mkDerivation (rec {
@@ -48,13 +49,20 @@ stdenv.mkDerivation (rec {
     hash = "sha256-W+OxRTVtemt2esw4P7IyGWXOonUN5ZuscjvzqkYvZbM=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    which
-    python3
-    git
-  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ cctools ];
+  nativeBuildInputs =
+    [
+      cmake
+      makeWrapper
+      which
+      python3
+      git
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Keep in sync with `PONY_OSX_PLATFORM`.
+      apple-sdk_13
+      (darwinMinVersionHook "13.0")
+      cctools.libtool
+    ];
 
   buildInputs = [
     libxml2
@@ -68,7 +76,7 @@ stdenv.mkDerivation (rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (replaceVars ./fix-darwin-build.patch {
-        libSystem = darwin.Libsystem;
+        apple-sdk = apple-sdk_13;
       })
     ];
 
diff --git a/pkgs/development/compilers/ponyc/fix-darwin-build.patch b/pkgs/development/compilers/ponyc/fix-darwin-build.patch
index bca8f19d537d..60446f73452e 100644
--- a/pkgs/development/compilers/ponyc/fix-darwin-build.patch
+++ b/pkgs/development/compilers/ponyc/fix-darwin-build.patch
@@ -1,18 +1,13 @@
 diff --git a/src/libponyc/codegen/genexe.c b/src/libponyc/codegen/genexe.c
-index 9ae3ff16..fdfe2bc5 100644
+index 3f0348eaa1..76b03030bf 100644
 --- a/src/libponyc/codegen/genexe.c
 +++ b/src/libponyc/codegen/genexe.c
-@@ -296,10 +296,10 @@ static bool link_exe(compile_t* c, ast_t* program,
-   char* ld_cmd = (char*)ponyint_pool_alloc_size(ld_len);
- 
+@@ -308,7 +308,7 @@
    snprintf(ld_cmd, ld_len,
--    "%s -execute -arch %.*s "
-+    "%s -execute "
+     "%s -execute -arch %.*s "
      "-o %s %s %s %s "
 -    "-L/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
--           linker, (int)arch_len, c->opt->triple, file_exe, file_o,
-+    "-L@libSystem@/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
-+           linker, file_exe, file_o,
++    "-L\"${SDKROOT:-${DEVELOPER_DIR:-@apple-sdk@}/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk}/usr/lib\" -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
+            linker, (int)arch_len, c->opt->triple, file_exe, file_o,
             lib_args, ponyrt, sanitizer_arg
      );
- 

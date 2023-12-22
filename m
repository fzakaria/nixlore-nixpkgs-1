From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cc-wrapper: cxxStdlib: expose solib and package separately
Date: Fri, 22 Dec 2023 02:48:06 +0000
Message-ID: <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947/commits/8eda4c36a50dab64377fe3d73a0e8dadb3eaac0e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix        | 11 +++++++----
 pkgs/development/cuda-modules/backend-stdenv.nix |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index e07d46564654..0b25d70b14a2 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -110,6 +110,9 @@ let
   gccForLibs_solib = getLib gccForLibs
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
+  # Analogously to cc_solib and gccForLibs_solib
+  libcxx_solib = "${lib.getLib libcxx}/lib";
+
   # The following two functions, `isGccArchSupported` and
   # `isGccTuneSupported`, only handle those situations where a flag
   # (`-march` or `-mtune`) is accepted by one compiler but rejected
@@ -270,14 +273,14 @@ stdenv.mkDerivation {
         givenGccForLibs = useGccForLibs && gccForLibs.langCC or false;
       in
       if (!givenLibcxx) && givenGccForLibs then
-        { kind = "libstdc++"; lib = gccForLibs; }
+        { kind = "libstdc++"; package = gccForLibs; solib = gccForLibs_solib; }
       else if givenLibcxx then
-        { kind = "libc++"; lib = libcxx; }
+        { kind = "libc++"; package = libcxx;  solib = libcxx_solib;}
       else
       # We're probably using the `libstdc++` that came with our `gcc`.
       # TODO: this is maybe not always correct?
       # TODO: what happens when `nativeTools = true`?
-        { kind = "libstdc++"; lib = cc_solib; }
+        { kind = "libstdc++"; package = cc; solib = cc_solib; }
     ;
 
     emacsBufferSetup = pkgs: ''
@@ -590,7 +593,7 @@ stdenv.mkDerivation {
       echo "$ccLDFlags" >> $out/nix-support/cc-ldflags
       echo "$ccCFlags" >> $out/nix-support/cc-cflags
     '' + optionalString (targetPlatform.isDarwin && (libcxx != null) && (cc.isClang or false)) ''
-      echo " -L${lib.getLib libcxx}/lib" >> $out/nix-support/cc-ldflags
+      echo " -L${libcxx_solib}" >> $out/nix-support/cc-ldflags
     ''
 
     ##
diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
index f57babdc9b57..ff54af3c2fb9 100644
--- a/pkgs/development/cuda-modules/backend-stdenv.nix
+++ b/pkgs/development/cuda-modules/backend-stdenv.nix
@@ -45,6 +45,6 @@ in
 
 # We should use libstdc++ at least as new as nixpkgs' stdenv's one.
 assert ((stdenv.cc.cxxStdlib.kind or null) == "libstdc++")
-  -> lib.versionAtLeast cxxStdlib.version stdenv.cc.cxxStdlib.lib.version;
+  -> lib.versionAtLeast cxxStdlib.version stdenv.cc.cxxStdlib.package.version;
 
 lib.extendDerivation assertCondition passthruExtra cudaStdenv

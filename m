From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/72] stdenv/freebsd: finish making things eval
Date: Sun, 17 Mar 2024 07:48:40 +0000
Message-ID: <296581.patch.3388edea0213@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/3388edea0213c9dc15ce9593f914490bc24c23e1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix |  2 +-
 pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix |  2 +-
 pkgs/stdenv/freebsd/default.nix                    | 13 ++++++++-----
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix b/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix
index 966489d9aef3..5bf160f23b31 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix
@@ -5,6 +5,6 @@ buildPackages.writeShellScriptBin "boot-install" (
   freebsd-lib.install-wrapper
   + ''
 
-    ${buildPackages.netbsd.install}/bin/xinstall "''${args[@]}"
+    ${buildPackages.coreutils}/bin/install "''${args[@]}"
   ''
 )
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
index dc215c18aecb..f650b927d4dd 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
@@ -18,6 +18,6 @@ let
     lib.concatMapStringsSep "\n" (path: "/${path}") sortedPaths
   );
 in
-runCommand "${pname}-filtered-src" { nativeBuildInputs = [ pkgsBuildBuild.rsync ]; } ''
+runCommand "${pname}-filtered-src" { nativeBuildInputs = [ (pkgsBuildBuild.rsync.override { enableZstd = false; enableXXHash = false; enableOpenSSL = false; enableLZ4 = false; }) ]; } ''
   rsync -a -r --files-from=${filterText} ${source}/ $out
 ''
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0773f4ab98b8..da718ea21b06 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -262,7 +262,7 @@ in
         name = "freebsd-boot-1-cc";
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils libcxx;
-        runtimeShell = "${prevStage.bashReal}/bin/bash";
+        runtimeShell = "${prevStage.bash}/bin/bash";
         expand-response-params = prevStage.expand-response-params;
         propagateDoc = false;
         nativeTools = false;
@@ -282,7 +282,7 @@ in
           name = "freebsd-boot-1-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
-          runtimeShell = "${prevStage.bashReal}/bin/bash";
+          runtimeShell = "${prevStage.bash}/bin/bash";
           expand-response-params = prevStage.expand-response-params;
           bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
@@ -378,11 +378,12 @@ in
           name = "freebsd-boot-2-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
+          runtimeShell = "${prevStage.bashReal}/bin/bash";
+          expand-response-params = prevStage.expand-response-params;
           bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
-          buildPackages = prevStage.buildPackages;
         };
       });
       overrides = self: super: {
@@ -461,8 +462,9 @@ in
         inherit lib stdenvNoCC;
         name = "freebsd-cc";
         inherit (prevStage.freebsd) libc;
-        inherit (prevStage) gnugrep coreutils;
+        inherit (prevStage) gnugrep coreutils expand-response-params;
         inherit (prevStage.llvmPackages) libcxx;
+        runtimeShell = "${prevStage.bash}/bin/bash";
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
@@ -481,11 +483,12 @@ in
           name = "freebsd-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
+          runtimeShell = "${prevStage.bash}/bin/bash";
+          expand-response-params = prevStage.expand-response-params;
           bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
-          buildPackages = prevStage.buildPackages;
         };
       };
       overrides = self: super: {

From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level/stage.nix: add pkgsLLVMLibc
Date: Mon, 09 Dec 2024 04:03:05 +0000
Message-ID: <363449.patch.41b14024d24b@nixpkgs.nixlore.dev>
In-Reply-To: <363449@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449/commits/41b14024d24bd7488b58d7a252f8f16b194d57f9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                       |  1 +
 lib/systems/inspect.nix                       |  1 +
 lib/systems/parse.nix                         |  3 +++
 pkgs/top-level/release-attrpaths-superset.nix |  1 +
 pkgs/top-level/release.nix                    |  1 +
 pkgs/top-level/stage.nix                      | 17 +++++++++++++++++
 6 files changed, 24 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 00f7f3523aa4..ec0106a13dac 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -102,6 +102,7 @@ let
         else if final.isMusl                  then "musl"
         else if final.isUClibc                then "uclibc"
         else if final.isAndroid               then "bionic"
+        else if final.isLLVMLibc              then "llvm"
         else if final.isLinux  /* default */  then "glibc"
         else if final.isFreeBSD               then "fblibc"
         else if final.isOpenBSD               then "oblibc"
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..de4df13cd811 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -113,6 +113,7 @@ rec {
     isGnu          = with abis; map (a: { abi = a; }) [ gnuabi64 gnuabin32 gnu gnueabi gnueabihf gnuabielfv1 gnuabielfv2 ];
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
+    isLLVMLibc     = [ { abi = abis.llvm; } ];
 
     isEfi = [
       { cpu = { family = "arm"; version = "6"; }; }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index fa3cc02647ae..e3e6ef16c6b0 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -416,6 +416,9 @@ rec {
     uclibceabihf = { float = "hard"; };
     uclibc       = {};
 
+    # LLVM libc
+    llvm         = {};
+
     unknown = {};
   };
 
diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 9a89062bd174..c306a64be585 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -50,6 +50,7 @@ let
 
     # cross packagesets
     pkgsLLVM = true;
+    pkgsLLVMLibc = true;
     pkgsMusl = true;
     pkgsStatic = true;
     pkgsCross = true;
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0140f0bd9d6a..167e546654b5 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -341,6 +341,7 @@ let
       agdaPackages = packagePlatforms pkgs.agdaPackages;
 
       pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
+      pkgsLLVMLibc.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsArocc.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsZig.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsMusl.stdenv = [ "x86_64-linux" "aarch64-linux" ];
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1cedd8dd1845..64bc2308f6da 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -98,6 +98,10 @@ let
           or lib.systems.parse.abis.musl;
       });
 
+  makeLLVMParsedPlatform = parsed:
+    (parsed // {
+      abi = lib.systems.parse.abis.llvm;
+    });
 
   stdenvAdapters = self: super:
     let
@@ -207,6 +211,19 @@ let
       };
     };
 
+    pkgsLLVMLibc = nixpkgsFun {
+      overlays = [ (self': super': {
+        pkgsLLVMLibc = super';
+      })] ++ overlays;
+      # Bootstrap a cross stdenv using LLVM libc.
+      # This is currently not possible when compiling natively,
+      # so we don't need to check hostPlatform != buildPlatform.
+      crossSystem = stdenv.hostPlatform // {
+        config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
+        libc = "llvm";
+      };
+    };
+
     pkgsArocc = nixpkgsFun {
       overlays = [
         (self': super': {

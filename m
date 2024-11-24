From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-utils: turn into package set
Date: Sun, 24 Nov 2024 17:17:44 +0000
Message-ID: <358769.patch.ab22b9661864@nixpkgs.nixlore.dev>
In-Reply-To: <358769@nixpkgs.nixlore.dev>
References: <358769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358769/commits/ab22b9661864491c71feda9bdd691e115a37bdaf
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-configurator/default.nix |  6 +++---
 pkgs/tools/misc/coreboot-utils/default.nix        | 13 +++++++------
 pkgs/tools/misc/diffoscope/default.nix            |  4 ++--
 pkgs/top-level/all-packages.nix                   | 14 +-------------
 4 files changed, 13 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
index d8e322421c75..f1c5d6083cdc 100644
--- a/pkgs/tools/misc/coreboot-configurator/default.nix
+++ b/pkgs/tools/misc/coreboot-configurator/default.nix
@@ -11,7 +11,7 @@
 , pkexecPath ? "pkexec"
 , pkg-config
 , yaml-cpp
-, nvramtool
+, coreboot-utils
 , systemd
 , qtbase
 , qtsvg
@@ -36,10 +36,10 @@ mkDerivation {
     substituteInPlace src/application/*.cpp \
       --replace '/usr/bin/pkexec' '${pkexecPath}' \
       --replace '/usr/bin/systemctl' '${lib.getBin systemd}/systemctl' \
-      --replace '/usr/sbin/nvramtool' '${lib.getExe nvramtool}'
+      --replace '/usr/sbin/nvramtool' '${lib.getExe coreboot-utils.nvramtool}'
 
     substituteInPlace src/resources/org.coreboot.nvramtool.policy \
-      --replace '/usr/sbin/nvramtool' '${lib.getExe nvramtool}'
+      --replace '/usr/sbin/nvramtool' '${lib.getExe coreboot-utils.nvramtool}'
 
     substituteInPlace src/resources/org.coreboot.reboot.policy \
       --replace '/usr/sbin/reboot' '${lib.getBin systemd}/reboot'
diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 7f2777b3a5d4..d73459d20685 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -56,6 +56,8 @@ let
           patchShebangs .
         '';
 
+        postFixup = "rm -rf $out/sbin";
+
         makeFlags = [
           "INSTALL=install"
           "PREFIX=${placeholder "out"}"
@@ -128,7 +130,6 @@ let
         "x86_64-linux"
         "i686-linux"
       ];
-      preInstall = "mkdir -p $out/sbin";
     };
     inteltool = generic {
       pname = "inteltool";
@@ -168,7 +169,7 @@ let
 
         runHook postInstall
       '';
-      postFixup = ''
+      fixupPhase = ''
         wrapProgram $out/bin/acpidump-all \
           --set PATH ${
             lib.makeBinPath [
@@ -179,21 +180,21 @@ let
               file
             ]
           }
+        runHook postFixup
       '';
     };
   };
 
 in
-utils
-// {
-  coreboot-utils =
+{
+  full =
     (buildEnv {
       name = "coreboot-utils-${version}";
       paths = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (lib.attrValues utils);
-      postBuild = "rm -rf $out/sbin";
     })
     // {
       inherit version;
       meta = commonMeta;
     };
 }
+// utils
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 55666e349a0d..9968f480fc52 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -9,10 +9,10 @@
   apktool,
   binutils-unwrapped-all-targets,
   bzip2,
-  cbfstool,
   cdrkit,
   colord,
   colordiff,
+  coreboot-utils,
   coreutils,
   cpio,
   db,
@@ -211,7 +211,7 @@ python.pkgs.buildPythonApplication rec {
         apksigcopier
         apksigner
         apktool
-        cbfstool
+        coreboot-utils.cbfstool
         colord
         enjarify
         ffmpeg
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 886f3fee91b2..36760bda5a95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2111,19 +2111,7 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  inherit (callPackages ../tools/misc/coreboot-utils { })
-    msrtool
-    cbmem
-    ifdtool
-    intelmetool
-    cbfstool
-    nvramtool
-    superiotool
-    ectool
-    inteltool
-    amdfwtool
-    acpidump-all
-    coreboot-utils;
+  coreboot-utils = callPackage ../tools/misc/coreboot-utils { };
 
   coreboot-configurator = libsForQt5.callPackage ../tools/misc/coreboot-configurator { };
 

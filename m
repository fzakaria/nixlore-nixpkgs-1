From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/72] freebsd: fix infinite recursion; remove premature drm stuff; add libncurses
Date: Sun, 17 Mar 2024 07:48:30 +0000
Message-ID: <296581.patch.c2820785c276@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/c2820785c2764980a0db7b142e7168e60d25f021
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/by-name/libncurses.nix        | 22 +++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/default.nix      | 16 ++++++--------
 2 files changed, 29 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libncurses.nix

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libncurses.nix b/pkgs/os-specific/bsd/freebsd/by-name/libncurses.nix
new file mode 100644
index 000000000000..73a96027cf74
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libncurses.nix
@@ -0,0 +1,22 @@
+{ lib, hostVersion, mkDerivation, libncurses-tinfo, ...}:
+mkDerivation {
+  path = "lib/ncurses/ncurses";
+  extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
+  #patches = /${patchesRoot}/tinfo-host-cc.patch;
+  #CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
+  MK_TESTS = "no";
+  clangFixup = true;
+  preBuild = lib.optionalString (hostVersion != "13.2") ''
+    make -C ../tinfo $makeFlags curses.h ncurses_dll.h ncurses_def.h
+  '';
+  buildInputs = lib.optionals (hostVersion != "13.2") [libncurses-tinfo];
+
+  # some packages depend on libncursesw.so.8
+  postInstall = ''
+    ln -s $out/lib/libncursesw.so.9 $out/lib/libncursesw.so.8
+  '';
+
+  #makeFlags = [
+  #  "STRIP=-s" # flag to install, not command
+  #] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index d5866cc48b2f..8c8e22f4ca2f 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -7,19 +7,20 @@ let
     callPackage = self.callPackage;
     directory = ./by-name;
   };
+  mkTerminate = terminate: target: if terminate then throw "Cannot recurse deeper than one level into FreeBSD scopes" else target;
 in byName // (with self; { inherit stdenv;
-  #stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
   # build a self which is parameterized with whatever the targeted version is
   # so e.g. pkgsCross.x86_64-freebsd.freebsd.branches."releng/14.0".buildFreebsd will get you
   # freebsd.branches."releng/14.0"
-  buildFreebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostBranch; });
-  branches = lib.flip lib.mapAttrs versions (branch: _: self.overrideScope (_: _: { hostBranch = branch; }));
+  buildFreebsd = mkTerminate terminate buildPackages.freebsd.overrideScope (_: _: { inherit hostBranch; terminate = true; });
+  branches = mkTerminate terminate lib.flip lib.mapAttrs versions (branch: _: self.overrideScope (_: _: { hostBranch = branch; terminate = true; }));
 
-  packages13 = self.overrideScope (_: _: { hostBranch = "release/13.2.0"; });
-  packages14 = self.overrideScope (_: _: { hostBranch = "release/14.0.0"; });
-  packagesGit = self.overrideScope (_: _: { hostBranch = "main"; });
+  packages13 = mkTerminate terminate self.overrideScope (_: _: { hostBranch = "release/13.2.0"; terminate = true; });
+  packages14 = mkTerminate terminate self.overrideScope (_: _: { hostBranch = "release/14.0.0"; terminate = true; });
+  packagesGit = mkTerminate terminate self.overrideScope (_: _: { hostBranch = "main"; terminate = true; });
+  terminate = false;
 
   hostBranch = let
     supportedBranches = builtins.attrNames (lib.filterAttrs (k: v: v.supported) versions);
@@ -72,7 +73,4 @@ in byName // (with self; { inherit stdenv;
 
   # libs, bins, and data
   libncurses-tinfo = if hostVersion == "13.2" then libncurses else byName.libncurses-tinfo;
-
-  drm-kmod-firmware-amd = self.drm-kmod-firmware.override { withIntel = false; };
-  drm-kmod-firmware-intel = self.drm-kmod-firmware.override { withAmd = false; };
 }))

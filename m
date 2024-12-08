From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: fix fhsenv version
Date: Sun, 08 Dec 2024 11:15:07 +0000
Message-ID: <363168.patch.86731c1e55c1@nixpkgs.nixlore.dev>
In-Reply-To: <363168@nixpkgs.nixlore.dev>
References: <363168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363168/commits/86731c1e55c19c36edad44e1d62e38677eb65a20
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/houdini/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 4a0a24239a0b..bfe0ba6e057f 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, writeScript, ncurses5, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
 
 buildFHSEnv rec {
-  name = "houdini-${unwrapped.version}";
+  inherit (unwrapped) pname version;
 
   # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
   dieWithParent = false;
@@ -76,7 +76,7 @@ buildFHSEnv rec {
       "houdini/sbin/sesinetd"
     ];
   in ''
-    WRAPPER=$out/bin/${name}
+    WRAPPER=$out/bin/houdini
     EXECUTABLES="${lib.concatStringsSep " " executables}"
     for executable in $EXECUTABLES; do
       mkdir -p $out/$(dirname $executable)
@@ -94,7 +94,7 @@ buildFHSEnv rec {
     "--ro-bind-try /etc/OpenCL/vendors /etc/OpenCL/vendors"  # this is the case of not NixOS
   ];
 
-  runScript = writeScript "${name}-wrapper" ''
+  runScript = writeScript "houdini-wrapper" ''
     # ncurses5 is needed by hfs ocl backend
     # workaround for this issue: https://github.com/NixOS/nixpkgs/issues/89769
     export LD_LIBRARY_PATH=${lib.makeLibraryPath [ncurses5]}:$LD_LIBRARY_PATH

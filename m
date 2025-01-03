From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: make houdini run again
Date: Fri, 03 Jan 2025 02:47:48 +0000
Message-ID: <370461.patch.d5ab5f922e9a@nixpkgs.nixlore.dev>
In-Reply-To: <370461@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461/commits/d5ab5f922e9a8bdbf05ad67425d9e976981afbe0
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #363168, houdini can't run anymore becase of infinite loop in
shell script. `extraInstallCommands` of #363168 gives such script
`$out/bin/houdini`:

```bash
\#!${stdenv.shell}
exec $out/bin/houdini ${unwrapped}/bin/houdini "$@"
```

This script exec itself infinitely.
---
 pkgs/by-name/ho/houdini/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index bfe0ba6e057f..5c5fc81dde57 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, writeScript, ncurses5, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
 
-buildFHSEnv rec {
-  inherit (unwrapped) pname version;
+buildFHSEnv {
+  pname = "houdini";
+  inherit (unwrapped) version;
 
   # houdini spawns hserver (and other license tools) that is supposed to live beyond the lifespan of houdini process
   dieWithParent = false;
@@ -76,7 +77,8 @@ buildFHSEnv rec {
       "houdini/sbin/sesinetd"
     ];
   in ''
-    WRAPPER=$out/bin/houdini
+    mv $out/bin/houdini $out/bin/houdini-wrapper
+    WRAPPER=$out/bin/houdini-wrapper
     EXECUTABLES="${lib.concatStringsSep " " executables}"
     for executable in $EXECUTABLES; do
       mkdir -p $out/$(dirname $executable)

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] freebsd: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:28:02 +0000
Message-ID: <340592.patch.202bfa48fd04@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/202bfa48fd04d3714345e8ed90a33f82befdaf62
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't test this, because freebsd.compat is failing with unrelated
errors for me.
---
 .../pkgs/freebsdSetupHook/setup-hook.sh       | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/freebsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/freebsd/pkgs/freebsdSetupHook/setup-hook.sh
index 96a3d14c80f7..ac6e9c12229a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/freebsdSetupHook/setup-hook.sh
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/freebsdSetupHook/setup-hook.sh
@@ -1,22 +1,22 @@
 setFreeBSDSrcTop() {
-  makeFlags="SRCTOP=$BSDSRCDIR $makeFlags"
+  prependToVar makeFlags "SRCTOP=$BSDSRCDIR"
 }
 
 addFreeBSDMakeFlags() {
-  makeFlags="SBINDIR=${!outputBin}/bin $makeFlags"
-  makeFlags="LIBEXECDIR=${!outputLib}/libexec $makeFlags"
-  makeFlags="LIBDATADIR=${!outputLib}/data $makeFlags"
-  makeFlags="INCLUDEDIR=${!outputDev}/include $makeFlags"
-  makeFlags="CONFDIR=${!outputBin}/etc $makeFlags"
-  makeFlags="MANDIR=${!outputMan}/share/man/man $makeFlags"
+  prependToVar makeFlags "SBINDIR=${!outputBin}/bin"
+  prependToVar makeFlags "LIBEXECDIR=${!outputLib}/libexec"
+  prependToVar makeFlags "LIBDATADIR=${!outputLib}/data"
+  prependToVar makeFlags "INCLUDEDIR=${!outputDev}/include"
+  prependToVar makeFlags "CONFDIR=${!outputBin}/etc"
+  prependToVar makeFlags "MANDIR=${!outputMan}/share/man/man"
 
   if [ -n "$debug" ]; then
-    makeFlags="DEBUGFILEDIR=${debug}/lib/debug $makeFlags"
+    prependToVar makeFlags "DEBUGFILEDIR=${debug}/lib/debug"
   else
-    makeFlags="DEBUGFILEDIR=${out}/lib/debug $makeFlags"
+    prependToVar makeFlags "DEBUGFILEDIR=${out}/lib/debug"
   fi
 
-  echo $makeFlags
+  echoCmd 'FreeBSD makeFlags' "${makeFlags[@]}"
 }
 
 postUnpackHooks+=(setFreeBSDSrcTop)

From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samba: fix cross build for FreeBSD
Date: Wed, 05 Mar 2025 20:58:02 +0000
Message-ID: <387401.patch.c01d0f67b378@nixpkgs.nixlore.dev>
In-Reply-To: <387401@nixpkgs.nixlore.dev>
References: <387401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387401/commits/c01d0f67b37885822c3586bc9bf376b352067e6b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Fix dependencies for stuff that is not needed or impossible to
   build on FreeBSD
2) Add various un-emulatable-cross pieces initially developed for tdb
3) Fix many issues related to samba not actually wanting to compile
   cross between different OSes.
---
 pkgs/by-name/td/tdb/package.nix           | 18 ++----
 pkgs/servers/samba/4.x.nix                | 67 +++++++++++++++++------
 pkgs/servers/samba/answers-x86_64-freebsd | 33 +++++++++++
 3 files changed, 90 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/servers/samba/answers-x86_64-freebsd

diff --git a/pkgs/by-name/td/tdb/package.nix b/pkgs/by-name/td/tdb/package.nix
index d247c82a9a30..5bd24e452082 100644
--- a/pkgs/by-name/td/tdb/package.nix
+++ b/pkgs/by-name/td/tdb/package.nix
@@ -69,21 +69,15 @@ stdenv.mkDerivation rec {
       "--bundled-libraries=NONE"
       "--builtin-libraries=replace"
     ]
-    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) (
-      [
-        "--cross-compile"
-      ]
-      ++ (
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "--cross-compile"
+      (
         if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
-          [
-            "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
-          ]
+          "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
         else
-          [
-            "--cross-answers=answers"
-          ]
+          "--cross-answers=answers"
       )
-    );
+    ];
 
   postFixup =
     if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 10946a0803d4..367ab9af8c27 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -57,7 +57,7 @@
   enableGlusterFS ? false,
   glusterfs,
   libuuid,
-  enableAcl ? (!stdenv.hostPlatform.isDarwin),
+  enableAcl ? stdenv.hostPlatform.isLinux,
   acl,
   enableLibunwind ? (!stdenv.hostPlatform.isDarwin),
   libunwind,
@@ -76,6 +76,16 @@ let
   };
 
   inherit (lib) optional optionals;
+
+  needsAnswers =
+    stdenv.hostPlatform != stdenv.buildPlatform
+    && !(stdenv.hostPlatform.emulatorAvailable buildPackages);
+  answers =
+    {
+      x86_64-freebsd = ./answers-x86_64-freebsd;
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "Need pre-generated answers file to compile for ${stdenv.hostPlatform.system}");
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "samba";
@@ -104,6 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/raboof/samba/-/commit/9995c5c234ece6888544cdbe6578d47e83dea0b5.patch";
       hash = "sha256-TVKK/7wGsfP1pVf8o1NwazobiR8jVJCCMj/FWji3f2A=";
     })
+    (fetchpatch {
+      name = "cross-compile.patch";
+      url = "https://gitlab.com/samba-team/samba/-/merge_requests/3990/diffs.patch?commit_id=52af20db81f24cbfaa6fef8233584fc40fc72d34";
+      hash = "sha256-GMPxM6KMtMPRljhRI+dDD2fOp+y5kpRqbjqkj19Du4Q=";
+    })
   ];
 
   nativeBuildInputs =
@@ -141,7 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
       popt
       dbus
       jansson
-      libbsd
       libarchive
       zlib
       gnutls
@@ -149,6 +163,9 @@ stdenv.mkDerivation (finalAttrs: {
       tdb
       libxcrypt
     ]
+    ++ optionals (!stdenv.hostPlatform.isBSD) [
+      libbsd
+    ]
     ++ optionals stdenv.hostPlatform.isLinux [
       liburing
       systemd
@@ -180,20 +197,33 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optional enableLibunwind libunwind
     ++ optional enablePam pam;
 
-  postPatch = ''
-    # Removes absolute paths in scripts
-    sed -i 's,/sbin/,,g' ctdb/config/functions
+  postPatch =
+    ''
+      # Removes absolute paths in scripts
+      sed -i 's,/sbin/,,g' ctdb/config/functions
 
-    # Fix the XML Catalog Paths
-    sed -i "s,\(XML_CATALOG_FILES=\"\),\1$XML_CATALOG_FILES ,g" buildtools/wafsamba/wafsamba.py
+      # Fix the XML Catalog Paths
+      sed -i "s,\(XML_CATALOG_FILES=\"\),\1$XML_CATALOG_FILES ,g" buildtools/wafsamba/wafsamba.py
 
-    patchShebangs ./buildtools/bin
-  '';
+      patchShebangs ./buildtools/bin
+    ''
+    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      substituteInPlace wscript source3/wscript nsswitch/wscript_build lib/replace/wscript source4/ntvfs/sysdep/wscript_configure --replace-fail 'sys.platform' '"${stdenv.hostPlatform.parsed.kernel.name}"'
+    '';
 
-  preConfigure = ''
-    export PKGCONFIG="$PKG_CONFIG"
-    export PYTHONHASHSEED=1
-  '';
+  preConfigure =
+    ''
+      export PKGCONFIG="$PKG_CONFIG"
+      export PYTHONHASHSEED=1
+    ''
+    + lib.optionalString needsAnswers ''
+      cp ${answers} answers
+      chmod +w answers
+    '';
+
+  env.NIX_LDFLAGS = lib.optionalString (
+    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+  ) "--undefined-version";
 
   wafConfigureFlags =
     [
@@ -220,11 +250,16 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optional enableProfiling "--with-profiling-data"
     ++ optional (!enableAcl) "--without-acl-support"
     ++ optional (!enablePam) "--without-pam"
-    ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) ([
       "--bundled-libraries=!asn1_compile,!compile_et"
       "--cross-compile"
-      "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
-    ]
+      (
+        if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
+          "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
+        else
+          "--cross-answers=answers"
+      )
+    ])
     ++ optionals stdenv.buildPlatform.is32bit [
       # By default `waf configure` spawns as many as available CPUs. On
       # 32-bit systems with many CPUs (like `i686` chroot on `x86_64`
diff --git a/pkgs/servers/samba/answers-x86_64-freebsd b/pkgs/servers/samba/answers-x86_64-freebsd
new file mode 100644
index 000000000000..c99b62861e83
--- /dev/null
+++ b/pkgs/servers/samba/answers-x86_64-freebsd
@@ -0,0 +1,33 @@
+Checking uname sysname type: "FreeBSD"
+Checking uname machine type: "amd64"
+Checking uname release type: "14.0-RELEASE"
+Checking uname version type: "FreeBSD 14.0-RELEASE #0 releng/14.0-n265380-f9716eee8ab4: Fri Nov 10 05:57:23 UTC 2023     root@releng1.nyi.freebsd.org:/usr/obj/usr/src/amd64.amd64/sys/GENERIC"
+rpath library support: OK
+-Wl,--version-script support: OK
+Checking getconf LFS_CFLAGS: (64, "")
+Checking for large file support without additional flags: OK
+Checking correct behavior of strtoll: OK
+Checking for working strptime: NO
+Checking for C99 vsnprintf: "1"
+Checking for HAVE_SHARED_MMAP: OK
+Checking for HAVE_INCOHERENT_MMAP: NO
+Checking for HAVE_SECURE_MKSTEMP: OK
+Checking for gnutls fips mode support: NO
+Checking value of NSIG: "32"
+Checking value of SIGRTMAX: "126"
+Checking value of SIGRTMIN: "65"
+Checking for a 64-bit host to support lmdb: OK
+Checking for *bsd style statfs with statfs.f_iosize: OK
+Checking errno of iconv for illegal multibyte sequence: OK
+Checking if can we convert from CP850 to UCS-2LE: OK
+Checking if can we convert from UTF-8 to UCS-2LE: OK
+Checking whether we can use Linux thread-specific credentials: NO
+Checking whether setreuid is available: OK
+Checking whether fcntl locking is available: OK
+Checking for the maximum value of the 'time_t' type: OK
+Checking whether the realpath function allows a NULL argument: OK
+Checking for ftruncate extend: OK
+Checking for readlink breakage: NO
+getcwd takes a NULL argument: OK
+checking for clnt_create(): OK
+for QUOTACTL_4B;  int quotactl(const char *path, int cmd, int id, char *addr): OK

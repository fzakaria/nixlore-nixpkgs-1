From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] darwin."10.13.6".Libc: Add missing headers to check
Date: Fri, 08 Dec 2023 22:26:25 +0000
Message-ID: <273012.patch.f38af49409ed@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012/commits/f38af49409edf40c663efb139a2dfc07af07af9f
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/Libc/10.13.6.nix    |  27 ++++
 .../Libc/headers-10.13.6.txt                  | 131 ++++++++++++++++++
 .../darwin/apple-source-releases/default.nix  |   5 +-
 3 files changed, 162 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libc/headers-10.13.6.txt

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
new file mode 100644
index 000000000000..9a9d00feb7eb
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
@@ -0,0 +1,27 @@
+{ appleDerivation', stdenvNoCC, ed, unifdef, fetchzip }:
+
+appleDerivation' stdenvNoCC {
+  nativeBuildInputs = [ ed unifdef ];
+
+  patches = [
+    ./0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
+  ];
+
+  installPhase = let Libc_old = fetchzip {
+      url = "https://github.com/apple-oss-distributions/Libc/archive/refs/tags/Libc-997.90.3.tar.gz";
+      hash = "sha256-B18RNO+Rai5XE52TKdJV7eknosTZ+bRERkiU12d/kPU=";
+    };
+  in ''
+    export SRCROOT=$PWD
+    export DSTROOT=$out
+    export PUBLIC_HEADERS_FOLDER_PATH=include
+    export PRIVATE_HEADERS_FOLDER_PATH=include
+    bash xcodescripts/headers.sh
+
+    cp ${./CrashReporterClient.h} $out/include/CrashReporterClient.h
+
+    cp ${Libc_old}/include/NSSystemDirectories.h $out/include
+  '';
+
+  appleHeaders = builtins.readFile ./headers-10.13.6.txt;
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/headers-10.13.6.txt b/pkgs/os-specific/darwin/apple-source-releases/Libc/headers-10.13.6.txt
new file mode 100644
index 000000000000..4a2588b64c44
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/headers-10.13.6.txt
@@ -0,0 +1,131 @@
+CrashReporterClient.h
+NSSystemDirectories.h
+__wctype.h
+_ctype.h
+_locale.h
+_regex.h
+_stdio.h
+_types.h
+_types/_intmax_t.h
+_types/_nl_item.h
+_types/_uint16_t.h
+_types/_uint32_t.h
+_types/_uint64_t.h
+_types/_uint8_t.h
+_types/_uintmax_t.h
+_types/_wctrans_t.h
+_types/_wctype_t.h
+_wctype.h
+_xlocale.h
+aio.h
+alloca.h
+ar.h
+arpa/ftp.h
+arpa/inet.h
+arpa/nameser_compat.h
+arpa/telnet.h
+arpa/tftp.h
+assert.h
+bitstring.h
+cpio.h
+crt_externs.h
+ctype.h
+db.h
+dirent.h
+dirstat.h
+disktab.h
+err.h
+errno.h
+execinfo.h
+fcntl.h
+fmtmsg.h
+fnmatch.h
+fsproperties.h
+fstab.h
+fts.h
+ftw.h
+get_compat.h
+getopt.h
+glob.h
+inttypes.h
+iso646.h
+langinfo.h
+libc.h
+libc_private.h
+libgen.h
+limits.h
+locale.h
+memory.h
+monetary.h
+monitor.h
+mpool.h
+msgcat.h
+ndbm.h
+nl_types.h
+nlist.h
+os/assumes.h
+os/debug_private.h
+paths.h
+poll.h
+printf.h
+protocols/routed.h
+protocols/rwhod.h
+protocols/talkd.h
+protocols/timed.h
+ranlib.h
+readpassphrase.h
+regex.h
+runetype.h
+search.h
+secure/_common.h
+secure/_stdio.h
+secure/_string.h
+secure/_strings.h
+semaphore.h
+sgtty.h
+signal.h
+stab.h
+standards.h
+stddef.h
+stdint.h
+stdio.h
+stdlib.h
+strhash.h
+string.h
+stringlist.h
+strings.h
+struct.h
+sys/acl.h
+sys/rbtree.h
+sys/statvfs.h
+sysexits.h
+syslog.h
+tar.h
+termios.h
+time.h
+timeconv.h
+ttyent.h
+tzfile.h
+ulimit.h
+unistd.h
+util.h
+utime.h
+utmpx.h
+utmpx_thread.h
+vis.h
+wchar.h
+wctype.h
+wordexp.h
+xlocale.h
+xlocale/__wctype.h
+xlocale/_ctype.h
+xlocale/_inttypes.h
+xlocale/_langinfo.h
+xlocale/_monetary.h
+xlocale/_regex.h
+xlocale/_stdio.h
+xlocale/_stdlib.h
+xlocale/_string.h
+xlocale/_time.h
+xlocale/_wchar.h
+xlocale/_wctype.h
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index cfc7e16ecaa0..005e06d1e402 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -342,7 +342,9 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
             # Have packages depend on each other
             # rather than previous versions.
             self."10.13.6"
-            { }."${namePath}" or namePath;
+            {
+              Libc = "Libc/10.13.6.nix";
+            }."${namePath}" or namePath;
       in
       {
         inherit (import ./macos-10.13.6.nix { applePackage' = applePackageMapping; })
@@ -350,6 +352,7 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
           copyfile
           Csu
           dyld
+          Libc
           libclosure
           Libinfo
           libmalloc

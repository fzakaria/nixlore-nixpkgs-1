From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbvnc: fix build with GCC 14
Date: Fri, 03 Jan 2025 07:29:00 +0000
Message-ID: <370523.patch.71399ae0c848@nixpkgs.nixlore.dev>
In-Reply-To: <370523@nixpkgs.nixlore.dev>
References: <370523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370523/commits/71399ae0c848d50492d607ff43654deba7a16d27
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbvnc/gcc14-fix.patch | 25 +++++++++++++++++++++++++
 pkgs/by-name/fb/fbvnc/package.nix     |  6 ++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fb/fbvnc/gcc14-fix.patch

diff --git a/pkgs/by-name/fb/fbvnc/gcc14-fix.patch b/pkgs/by-name/fb/fbvnc/gcc14-fix.patch
new file mode 100644
index 000000000000..c53156e830c1
--- /dev/null
+++ b/pkgs/by-name/fb/fbvnc/gcc14-fix.patch
@@ -0,0 +1,25 @@
+diff --git a/vncauth.c b/vncauth.c
+index 79c4448..6348007 100644
+--- a/vncauth.c
++++ b/vncauth.c
+@@ -26,6 +26,7 @@
+ #include <string.h>
+ #include <sys/types.h>
+ #include <sys/stat.h>
++#include <time.h>
+ #include <unistd.h>
+ 
+ #include "vncauth.h"
+diff --git a/vncauth.h b/vncauth.h
+index 86dc455..7fdb8d4 100644
+--- a/vncauth.h
++++ b/vncauth.h
+@@ -25,6 +25,8 @@
+ #define CHALLENGESIZE 16
+ 
+ extern int vncEncryptAndStorePasswd(char *passwd, char *fname);
++extern int vncEncryptAndStorePasswd2(char *passwd, char *passwdViewOnly, char *fname);
+ extern char *vncDecryptPasswdFromFile(char *fname);
++extern int vncDecryptPasswdFromFile2(char *fname, char *passwdFullControl, char *passwdViewOnly);
+ extern void vncRandomBytes(unsigned char *bytes);
+ extern void vncEncryptBytes(unsigned char *bytes, char *passwd);
diff --git a/pkgs/by-name/fb/fbvnc/package.nix b/pkgs/by-name/fb/fbvnc/package.nix
index 74934166b9d9..edcf7eb92dc5 100644
--- a/pkgs/by-name/fb/fbvnc/package.nix
+++ b/pkgs/by-name/fb/fbvnc/package.nix
@@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-oT7+6kIeFDgU6GbcHYQ6k0jCU84p8fTEVgUozYMkeVI=";
   };
 
+  patches = [
+    # GCC 14 errors on missing function definitions
+    # https://github.com/zohead/fbvnc/pull/3
+    ./gcc14-fix.patch
+  ];
+
   makeFlags = [
     "CC:=$(CC)"
   ];

From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd: add patch for _PATH_LOCALE default value
Date: Fri, 07 Mar 2025 05:56:32 +0000
Message-ID: <387804.patch.d5bd4295f61e@nixpkgs.nixlore.dev>
In-Reply-To: <387804@nixpkgs.nixlore.dev>
References: <387804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387804/commits/d5bd4295f61ef4c300bfe7e2fdadd254b3d80911
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/patches/14.1/path-locale.patch      | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.1/path-locale.patch

diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/path-locale.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/path-locale.patch
new file mode 100644
index 000000000000..9b44d4b03c32
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.1/path-locale.patch
@@ -0,0 +1,13 @@
+diff --git a/include/paths.h b/include/paths.h
+index f8861ea4e5a8..d6aac29ed5a8 100644
+--- a/include/paths.h
++++ b/include/paths.h
+@@ -71,7 +71,7 @@
+ #define	_PATH_IFCONFIG	"/sbin/ifconfig"
+ #define	_PATH_KMEM	"/dev/kmem"
+ #define	_PATH_LIBMAP_CONF	"/etc/libmap.conf"
+-#define	_PATH_LOCALE	"/usr/share/locale"
++#define	_PATH_LOCALE	"/run/current-system/sw/share/locale"
+ #define	_PATH_LOGIN	"/usr/bin/login"
+ #define	_PATH_MAILDIR	"/var/mail"
+ #define	_PATH_MAN	"/usr/share/man"

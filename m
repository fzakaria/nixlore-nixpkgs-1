From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/62] curl: fix CVE-2024-6197
Date: Tue, 30 Jul 2024 07:34:16 +0000
Message-ID: <331031.patch.99892b299dcb@nixpkgs.nixlore.dev>
In-Reply-To: <331031@nixpkgs.nixlore.dev>
References: <331031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331031/commits/99892b299dcb3930c384f4eb74ae252ddb535d8a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://curl.se/docs/CVE-2024-6197.html
---
 ...001-x509asn1-remove-superfluous-free.patch | 28 +++++++++++++++++++
 pkgs/tools/networking/curl/default.nix        |  5 +++-
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/curl/0001-x509asn1-remove-superfluous-free.patch

diff --git a/pkgs/tools/networking/curl/0001-x509asn1-remove-superfluous-free.patch b/pkgs/tools/networking/curl/0001-x509asn1-remove-superfluous-free.patch
new file mode 100644
index 000000000000..a781d3156340
--- /dev/null
+++ b/pkgs/tools/networking/curl/0001-x509asn1-remove-superfluous-free.patch
@@ -0,0 +1,28 @@
+freeing stack buffer in utf8asn1str
+https://curl.se/docs/CVE-2024-6197.html
+
+From 8718ae9a4f4d4803530a3253a074021d612a85d4 Mon Sep 17 00:00:00 2001
+From: z2_ <88509734+z2-2z@users.noreply.github.com>
+Date: Fri, 28 Jun 2024 14:45:47 +0200
+Subject: [PATCH] x509asn1: remove superfluous free()
+
+(cherry picked from commit 3a537a4db9e65e545ec45b1b5d5575ee09a2569d)
+---
+ lib/vtls/x509asn1.c | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/lib/vtls/x509asn1.c b/lib/vtls/x509asn1.c
+index da079361d..2ccf6327a 100644
+--- a/lib/vtls/x509asn1.c
++++ b/lib/vtls/x509asn1.c
+@@ -389,7 +389,6 @@ utf8asn1str(struct dynbuf *to, int type, const char *from, const char *end)
+         if(wc >= 0x00000800) {
+           if(wc >= 0x00010000) {
+             if(wc >= 0x00200000) {
+-              free(buf);
+               /* Invalid char. size for target encoding. */
+               return CURLE_WEIRD_SERVER_REPLY;
+             }
+-- 
+2.45.2
+
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 0bd65a307b0b..81fd1c7c124d 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -59,10 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-b+oqrGpGEPvQQAr7C83b5yWKZMY/H2jlhV68DGWXEM0=";
   };
 
-  patches = lib.optionals (lib.versionOlder finalAttrs.version "8.7.2") [
+  patches = [
     # https://github.com/curl/curl/pull/13219
     # https://github.com/newsboat/newsboat/issues/2728
     ./8.7.1-compression-fix.patch
+
+    # https://curl.se/docs/CVE-2024-6197.html
+    ./0001-x509asn1-remove-superfluous-free.patch
   ];
 
   postPatch = ''

From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: 2022.83 -> 2024.86
Date: Fri, 27 Dec 2024 19:55:05 +0000
Message-ID: <368627.patch.f25b22df56b6@nixpkgs.nixlore.dev>
In-Reply-To: <368627@nixpkgs.nixlore.dev>
References: <368627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368627/commits/f25b22df56b6272c3e71d82ed01db6121bccfa5c
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dropbear/package.nix     | 4 ++--
 pkgs/by-name/dr/dropbear/pass-path.patch | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index 72369b720249..dfcd5539d939 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -20,11 +20,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "dropbear";
-  version = "2022.83";
+  version = "2024.86";
 
   src = fetchurl {
     url = "https://matt.ucc.asn.au/dropbear/releases/dropbear-${version}.tar.bz2";
-    sha256 = "sha256-vFoSH/vJS1FxrV6+Ab5CdG1Qqnl8lUmkY5iUoWdJRDs=";
+    sha256 = "sha256-54k23/w5Xy4NsJkyHWvmWRkJZrmXErVcUw3QoYIuCl4=";
   };
 
   CFLAGS = lib.pipe (lib.attrNames dflags) [
diff --git a/pkgs/by-name/dr/dropbear/pass-path.patch b/pkgs/by-name/dr/dropbear/pass-path.patch
index 6f37d0155744..003e162add65 100644
--- a/pkgs/by-name/dr/dropbear/pass-path.patch
+++ b/pkgs/by-name/dr/dropbear/pass-path.patch
@@ -1,7 +1,7 @@
-diff --git a/svr-chansession.c b/svr-chansession.c
+diff --git a/src/svr-chansession.c b/src/svr-chansession.c
 index 9ae2e60..2db7598 100644
---- a/svr-chansession.c
-+++ b/svr-chansession.c
+--- a/src/svr-chansession.c
++++ b/src/svr-chansession.c
 @@ -948,6 +948,8 @@ static void addchildpid(struct ChanSess *chansess, pid_t pid) {
  static void execchild(const void *user_data) {
  	const struct ChanSess *chansess = user_data;

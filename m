From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ipmiutil: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:41 +0000
Message-ID: <600993.patch.823e108d7faf@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/823e108d7faff8ec3a76a1d2ff9090a12ad70072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmiutil/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipmiutil/package.nix b/pkgs/by-name/ip/ipmiutil/package.nix
index 3368b1b58e66..862ccd1a7d9b 100644
--- a/pkgs/by-name/ip/ipmiutil/package.nix
+++ b/pkgs/by-name/ip/ipmiutil/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   openssl,
 }:
@@ -14,7 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-N/m8jmsYwRVeTV6jjIe4OQi3rMekT7xeOvST8m74t2c=";
   };
 
-  buildInputs = [ openssl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    openssl # Version check in configure
+  ];
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the scripts in bin and share/ipmiutil
+    openssl
+  ];
 
   preBuild = ''
     sed -e "s@/usr@$out@g" -i Makefile */Makefile */*/Makefile

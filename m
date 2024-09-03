From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hwinfo: write version info to file
Date: Tue, 03 Sep 2024 10:13:02 +0000
Message-ID: <339225.patch.61b031319114@nixpkgs.nixlore.dev>
In-Reply-To: <339225@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225/commits/61b031319114f0c06290d2f715aaf936e5f179f9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more robust i.e. when we added another make command
---
 pkgs/by-name/hw/hwinfo/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index c0de2d264862..646c246e4cc4 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # used by the build system
+    echo ${finalAttrs.version} > VERSION
     # Replace /usr paths with Nix store paths
     substituteInPlace Makefile \
       --replace-fail "/sbin" "/bin" \
@@ -60,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "LIBDIR=/lib"
-    "HWINFO_VERSION=${finalAttrs.version}"
   ];
 
   installFlags = [ "DESTDIR=$(out)" ];

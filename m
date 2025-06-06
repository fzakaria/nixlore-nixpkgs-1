From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: unbreak cross eval
Date: Fri, 06 Jun 2025 19:30:43 +0000
Message-ID: <414576.patch.1e5032d31aa8@nixpkgs.nixlore.dev>
In-Reply-To: <414576@nixpkgs.nixlore.dev>
References: <414576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414576/commits/1e5032d31aa83eb4c03c7ee8e78ed92b32b065cb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index cc5a36f5afbd..58cc701e9efc 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -22,7 +22,7 @@
   tcb,
 }:
 let
-  glibc =
+  glibc' =
     if stdenv.hostPlatform != stdenv.buildPlatform then
       glibc
     else
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withTcb "--with-tcb";
 
   preBuild = lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
-    substituteInPlace lib/nscd.c --replace /usr/sbin/nscd ${glibc.bin}/bin/nscd
+    substituteInPlace lib/nscd.c --replace /usr/sbin/nscd ${glibc'.bin}/bin/nscd
   '';
 
   postInstall = ''

From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvis: unbreak
Date: Sat, 22 Mar 2025 13:46:51 +0000
Message-ID: <392102.patch.8715fb4f5818@nixpkgs.nixlore.dev>
In-Reply-To: <392102@nixpkgs.nixlore.dev>
References: <392102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392102/commits/8715fb4f5818869624cb7dac9980a937891a5a74
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable check for the NEED_WAIT_H macro to always include <sys/wait.h>
as it fails otherwise with gcc14 and newer compilers.
---
 pkgs/by-name/el/elvis/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
index b3740b94bfe2..fe32e110c66b 100644
--- a/pkgs/by-name/el/elvis/package.nix
+++ b/pkgs/by-name/el/elvis/package.nix
@@ -42,7 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace configure \
-      --replace-fail '-lcurses' '-lncurses'
+      --replace-fail '-lcurses' '-lncurses' \
+      --replace-fail 'if [ -f /usr/include/sys/wait.h ]' 'if true'
   '';
 
   installPhase = ''

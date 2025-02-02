From: "midnightveil" <midnight@trainwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armhf-embedded: revert to gcc default march/mabi
Date: Sun, 02 Feb 2025 13:26:20 +0000
Message-ID: <378817.patch.f4bb96da2911@nixpkgs.nixlore.dev>
In-Reply-To: <378817@nixpkgs.nixlore.dev>
References: <378817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378817/commits/f4bb96da29114c23331d980c558f8b6fceda3e86
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug report mentioned was an 8.0 regresion
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=83105

It seems to have been fixed before the date of the 8.1 release.

Either way, gcc8 is no longer packaged within nixpkgs, so we can
remove this flag now.
---
 lib/systems/examples.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 223de50f67dd..d2a751698a22 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -196,12 +196,6 @@ rec {
   armhf-embedded = {
     config = "arm-none-eabihf";
     libc = "newlib";
-    # GCC8+ does not build without this
-    # (https://www.mail-archive.com/gcc-bugs@gcc.gnu.org/msg552339.html):
-    gcc = {
-      arch = "armv5t";
-      fpu = "vfp";
-    };
   };
 
   aarch64-embedded = {

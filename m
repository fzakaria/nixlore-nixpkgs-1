From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] erofs-utils: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:18 +0000
Message-ID: <396168.patch.d46762a62c03@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/d46762a62c03038144f11402eb2a4297d0db05c8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erofs-utils/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/erofs-utils/package.nix b/pkgs/by-name/er/erofs-utils/package.nix
index b4897125f0b1..0cfd91c9ec35 100644
--- a/pkgs/by-name/er/erofs-utils/package.nix
+++ b/pkgs/by-name/er/erofs-utils/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   stdenv,
   fetchurl,
   autoreconfHook,
@@ -14,7 +15,7 @@
   libdeflate,
   libselinux,
   fuseSupport ? stdenv.hostPlatform.isLinux,
-  selinuxSupport ? false,
+  selinuxSupport ? config.selinuxSupport,
 }:
 
 stdenv.mkDerivation (finalAttrs: {

From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibcInfo: Fix build
Date: Sun, 29 Dec 2024 05:14:02 +0000
Message-ID: <369004.patch.c8c28f112dc7@nixpkgs.nixlore.dev>
In-Reply-To: <369004@nixpkgs.nixlore.dev>
References: <369004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369004/commits/c8c28f112dc74af04f080f22424a6f15709f011b
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of glibcInfo has been broken since
d86588d23033955df991216f49e334fc9b0e36f1 (from NixOS/nixpkgs#357052).

The common derivation had a makeFlags added which the info derivation
was overriding. The manual says build targets should be put in
buildFlags instead of makeFlags anyways, and doing so removes the
conflict.
---
 pkgs/development/libraries/glibc/info.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/info.nix b/pkgs/development/libraries/glibc/info.nix
index 380ee25907a2..7d3619d768ad 100644
--- a/pkgs/development/libraries/glibc/info.nix
+++ b/pkgs/development/libraries/glibc/info.nix
@@ -16,7 +16,7 @@ callPackage ./common.nix { } {
     perl
   ];
 
-  makeFlags = [ "info" ];
+  buildFlags = [ "info" ];
 
   # I don't know why the info is not generated in 'build'
   # Somehow building the info still does not work, because the final

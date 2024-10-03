From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] newlib: enable parallel build
Date: Thu, 03 Oct 2024 01:21:52 +0000
Message-ID: <346040.patch.ba4cff624eb7@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/ba4cff624eb7fa907ea0383d6fef4bcbef8af6c4
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... for massively decreasing the build time. On my laptop, this drops
build times from 40s to 10s.
---
 pkgs/development/misc/newlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index f9490ac1d2bf..644017a886da 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-newlib-retargetable-locking"
   ]);
 
+  enableParallelBuilding = true;
   dontDisableStatic = true;
 
   # apply necessary nano changes from https://developer.arm.com/-/media/Files/downloads/gnu/12.2.rel1/manifest/copy_nano_libraries.sh?rev=4c50be6ccb9c4205a5262a3925317073&hash=1375A7B0A1CD0DB9B9EB0D2B574ADF66

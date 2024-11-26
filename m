From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rman: fix build with GCC 14
Date: Tue, 26 Nov 2024 17:44:38 +0000
Message-ID: <359353.patch.662205865507@nixpkgs.nixlore.dev>
In-Reply-To: <359353@nixpkgs.nixlore.dev>
References: <359353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359353/commits/662205865507cd7a4216f99ba08fd8619e78e7b9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rman/package.nix b/pkgs/by-name/rm/rman/package.nix
index c3c044fef000..ff5248f1d7db 100644
--- a/pkgs/by-name/rm/rman/package.nix
+++ b/pkgs/by-name/rm/rman/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
   doCheck = false; # "check" target is probably meant to do "installcheck" or something
 

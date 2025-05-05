From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] LPCNet: Remove unnecessary LD_LIBRARY_PATH in preCheck
Date: Mon, 05 May 2025 10:54:48 +0000
Message-ID: <404338.patch.c0e22beb53f5@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338/commits/c0e22beb53f5b414e6b4dcce6c9203ce5bb79386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/LPCNet/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/lp/LPCNet/package.nix b/pkgs/by-name/lp/LPCNet/package.nix
index 0af7e7e3fb94..68b09909cdd8 100644
--- a/pkgs/by-name/lp/LPCNet/package.nix
+++ b/pkgs/by-name/lp/LPCNet/package.nix
@@ -42,9 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  preCheck = ''
-    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/build/source/build/src"
-  '';
 
   meta = {
     description = "Experimental Neural Net speech coding for FreeDV";

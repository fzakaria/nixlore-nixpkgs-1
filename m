From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] heimdall: Unmark other platforms as broken
Date: Thu, 15 May 2025 21:18:38 +0000
Message-ID: <407464.patch.fec10c8818a4@nixpkgs.nixlore.dev>
In-Reply-To: <407464@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464/commits/fec10c8818a42dad7d2bedd7727ad05205b2d852
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windows with frontend depends on broken packages to compile, but there
is no reason to believe that it wouldn't work once qtbase is fixed up
given that the command line version works just fine.
---
 pkgs/by-name/he/heimdall/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
index dc871b0e4232..bfa6860f0922 100644
--- a/pkgs/by-name/he/heimdall/package.nix
+++ b/pkgs/by-name/he/heimdall/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    broken = enableGUI && !stdenv.hostPlatform.isLinux;
     description = "Cross-platform open-source tool suite used to flash firmware onto Samsung Galaxy devices";
     homepage = "https://git.sr.ht/~grimler/Heimdall";
     license = lib.licenses.mit;

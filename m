From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/82] immersed-vr: fix build
Date: Tue, 12 Dec 2023 07:04:47 +0000
Message-ID: <273719.patch.c9988c22651b@nixpkgs.nixlore.dev>
In-Reply-To: <273719@nixpkgs.nixlore.dev>
References: <273719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273719/commits/c9988c22651bd7fb4b80fb1ab34ab56c9b83a241
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index 0cf8ef3e17ab..09afbb9a6740 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -5,17 +5,12 @@
 appimageTools.wrapType2 rec {
   pname = "immersed-vr";
   version = "9.6";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://web.archive.org/web/20231011083250/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
     hash = "sha256-iA0SQlPktETFXEqCbSoWV9NaWVahkPa6qO4Cfju0aBQ=";
   };
 
-  extraInstallCommands = ''
-    mv $out/bin/{${name},${pname}}
-  '';
-
   extraPkgs = pkgs: with pkgs; [
     libthai
   ];

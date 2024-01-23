From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/88] immersed-vr: fix build
Date: Tue, 23 Jan 2024 14:03:37 +0000
Message-ID: <283222.patch.bf3fc49e0bb3@nixpkgs.nixlore.dev>
In-Reply-To: <283222@nixpkgs.nixlore.dev>
References: <283222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283222/commits/bf3fc49e0bb35f6aa5c030df294bb34c72c02d2e
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index 70cce2b97630..8e0a29b67c9c 100644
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
   meta = with lib; {
     description = "A VR coworking platform";
     homepage = "https://immersed.com";

From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vorbisgain: Remove patchPhase
Date: Wed, 08 Jan 2025 02:06:33 +0000
Message-ID: <372004.patch.47eeefaba3b8@nixpkgs.nixlore.dev>
In-Reply-To: <372004@nixpkgs.nixlore.dev>
References: <372004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372004/commits/47eeefaba3b8e2cf0973d2460bbe06a5742a9653
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- configure is already executable in 0.37
- The man page is installed just fine even without --mandir
---
 pkgs/by-name/vo/vorbisgain/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/vo/vorbisgain/package.nix b/pkgs/by-name/vo/vorbisgain/package.nix
index ca7b62c7715b..6f2e143ca661 100644
--- a/pkgs/by-name/vo/vorbisgain/package.nix
+++ b/pkgs/by-name/vo/vorbisgain/package.nix
@@ -22,11 +22,6 @@ stdenv.mkDerivation rec {
     libvorbis
   ];
 
-  patchPhase = ''
-    chmod -v +x configure
-    configureFlags="--mandir=$out/share/man"
-  '';
-
   meta = with lib; {
     homepage = "https://sjeng.org/vorbisgain.html";
     description = "Utility that corrects the volume of an Ogg Vorbis file to a predefined standardized loudness";

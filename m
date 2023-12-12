From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/82] framesh: fix build
Date: Tue, 12 Dec 2023 07:04:44 +0000
Message-ID: <273719.patch.1c1a03eef624@nixpkgs.nixlore.dev>
In-Reply-To: <273719@nixpkgs.nixlore.dev>
References: <273719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273719/commits/1c1a03eef6242f3a26ee81c118330b0ff77f677c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/framesh/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
index 68eaf2a1adff..b1a163129b36 100644
--- a/pkgs/applications/blockchains/framesh/default.nix
+++ b/pkgs/applications/blockchains/framesh/default.nix
@@ -16,7 +16,6 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/frame.desktop $out/share/applications/frame.desktop
     install -m 444 -D ${appimageContents}/frame.png \
       $out/share/icons/hicolor/512x512/apps/frame.png

From: "Bartosz Wojno" <bartoszwjn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worldofgoo: don't strip debug symbols
Date: Wed, 25 Dec 2024 03:56:12 +0000
Message-ID: <368058.patch.dcc61ce6d89d@nixpkgs.nixlore.dev>
In-Reply-To: <368058@nixpkgs.nixlore.dev>
References: <368058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368058/commits/dcc61ce6d89d816097f5c96f357b7e85cb4e6e1b
X-GitHub-Login: bartoszwjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program fails to launch without this.
---
 pkgs/by-name/wo/worldofgoo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
index e4b3ddf5a5b2..646a4975ec8c 100644
--- a/pkgs/by-name/wo/worldofgoo/package.nix
+++ b/pkgs/by-name/wo/worldofgoo/package.nix
@@ -73,6 +73,8 @@ stdenv.mkDerivation rec {
     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath $libPath $out/bin/WorldOfGoo.bin.${arch}
   '';
 
+  dontStrip = true;
+
   meta = with lib; {
     description = "Physics based puzzle game";
     longDescription = ''

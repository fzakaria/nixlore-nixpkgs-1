From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexfiend: add auto update script
Date: Sun, 07 Apr 2024 17:17:41 +0000
Message-ID: <302391.patch.cef0a490120b@nixpkgs.nixlore.dev>
In-Reply-To: <302391@nixpkgs.nixlore.dev>
References: <302391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302391/commits/cef0a490120bf64c7f81a5a45705173c5bbf18d5
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/hexfiend/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/hexfiend/default.nix b/pkgs/os-specific/darwin/hexfiend/default.nix
index df81d7882d00..2a5ec7a461c5 100644
--- a/pkgs/os-specific/darwin/hexfiend/default.nix
+++ b/pkgs/os-specific/darwin/hexfiend/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, undmg }:
+{ stdenv, lib, fetchurl, undmg, nix-update-script }:
 
 let
   urlSuffix = version: if lib.versions.patch == 0 then
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     cp -R . "$out/Applications/Hex Fiend.app"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Open-source macOS hex editor";
     homepage = "http://hexfiend.com/";

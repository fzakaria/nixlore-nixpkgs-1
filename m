From: "Stephen Andary" <stephen@jamminmusic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Still Failing - temp update to remove electron = electron_25
Date: Fri, 15 Dec 2023 14:44:51 +0000
Message-ID: <274476.patch.1b6e134ceb43@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476/commits/1b6e134ceb438d9f766079119f0317215c2fa47d
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 57560007a7e2..623d8cc53b7b 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -13,7 +13,6 @@
 stdenv.mkDerivation rec {
   pname = "etcher";
   version = "1.18.13";
-  electron = electron_25;
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
@@ -52,7 +51,7 @@ stdenv.mkDerivation rec {
     cp -a usr/share/* $out/share
     cp -a opt/balenaEtcher/{locales,resources} $out/share/${pname}
 
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_25}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app
 
     substituteInPlace $out/share/applications/balena-etcher.desktop \

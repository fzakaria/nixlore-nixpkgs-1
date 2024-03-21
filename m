From: "Andrey Voronkov" <andrey.voronkov@sbermarket.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use same major version of electron which mattermost-desktop uses itself; find electron binary via lib.getExe
Date: Thu, 21 Mar 2024 14:22:26 +0000
Message-ID: <297733.patch.605943cd0744@nixpkgs.nixlore.dev>
In-Reply-To: <297733@nixpkgs.nixlore.dev>
References: <297733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297733/commits/605943cd07445f2919a7a0217099a67d5481ab60
X-GitHub-Login: Antiarchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cb1c2d5ac78d9af80606cadf351681d17f6979f)
---
 .../instant-messengers/mattermost-desktop/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
index 046c3344b97b..7b9246300c06 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchurl
-, electron_28
+, electron_27
 , makeWrapper
 }:
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     substituteInPlace $out/share/applications/Mattermost.desktop \
       --replace /share/mattermost-desktop/mattermost-desktop /bin/mattermost-desktop
 
-    makeWrapper ${electron_28}/bin/electron $out/bin/${pname} \
+    makeWrapper '${lib.getExe electron_27}' $out/bin/${pname} \
       --add-flags $out/share/${pname}/app.asar
 
     runHook postInstall

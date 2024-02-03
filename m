From: "Topi" <17724308+prTopi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freetube: make compatible with NIXOS_OZONE_WL
Date: Sat, 03 Feb 2024 21:57:27 +0000
Message-ID: <286160.patch.aaac2f038a45@nixpkgs.nixlore.dev>
In-Reply-To: <286160@nixpkgs.nixlore.dev>
References: <286160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286160/commits/aaac2f038a454ef3a29abbf6793ba8ac903cfdff
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/freetube/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index b5a8221b7fdf..ef41f49d7a0f 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -39,7 +39,8 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --add-flags $out/share/${pname}/resources/app.asar
+      --add-flags $out/share/${pname}/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
   '';
 
   meta = with lib; {

From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] gamepad-tool: remove absolute icon path
Date: Mon, 14 Oct 2024 19:07:20 +0000
Message-ID: <348601.patch.824cbe992255@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/824cbe992255b202ac4d2005a0d4b739e14a7973
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ga/gamepad-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gamepad-tool/package.nix b/pkgs/by-name/ga/gamepad-tool/package.nix
index f31c4ca927ad..3ca6cabddf62 100644
--- a/pkgs/by-name/ga/gamepad-tool/package.nix
+++ b/pkgs/by-name/ga/gamepad-tool/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r usr/share/icons $out/share/icons
     substitute usr/share/applications/gamepad-tool-debian.desktop \
       $out/share/applications/gamepad-tool.desktop \
-      --replace "/usr/share/icons/hicolor/256x256/apps/gamepad-tool.png" "$out/share/icons/hicolor/256x256/apps/gamepad-tool.png"
+      --replace-fail "/usr/share/icons/hicolor/256x256/apps/gamepad-tool.png" "gamepad-tool"
     runHook postInstall
   '';
 

From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] gamepad-tool: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:19 +0000
Message-ID: <348601.patch.97ac49b09c74@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/97ac49b09c7477de806aa71fc39264deb112aa2d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ga/gamepad-tool/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ga/gamepad-tool/package.nix b/pkgs/by-name/ga/gamepad-tool/package.nix
index 4e7b03bdb4af..f31c4ca927ad 100644
--- a/pkgs/by-name/ga/gamepad-tool/package.nix
+++ b/pkgs/by-name/ga/gamepad-tool/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r usr/share/icons $out/share/icons
     substitute usr/share/applications/gamepad-tool-debian.desktop \
       $out/share/applications/gamepad-tool.desktop \
-      --replace "Exec=gamepad-tool" "Exec=$out/bin/gamepad-tool" \
       --replace "/usr/share/icons/hicolor/256x256/apps/gamepad-tool.png" "$out/share/icons/hicolor/256x256/apps/gamepad-tool.png"
     runHook postInstall
   '';

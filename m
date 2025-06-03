From: "Lorenzo Rizzotti" <Lore.rizzotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] refactor: remove absolute path from desktop entry
Date: Tue, 03 Jun 2025 17:10:23 +0000
Message-ID: <413657.patch.db5016381f8e@nixpkgs.nixlore.dev>
In-Reply-To: <413657@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657/commits/db5016381f8e4e412ed015d29b5aca497f60f1a7
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/ex/expo-orbit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
index 1b3aded2697f..6fc8e50258c5 100644
--- a/pkgs/by-name/ex/expo-orbit/package.nix
+++ b/pkgs/by-name/ex/expo-orbit/package.nix
@@ -94,7 +94,7 @@ in
       wrapProgram $out/bin/expo-orbit \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true}}"
 
-      sed -i "s|Exec.*$|Exec=$out/bin/expo-orbit %U|" $out/share/applications/expo-orbit.desktop
+      sed -i "s|Exec.*$|Exec=expo-orbit %U|" $out/share/applications/expo-orbit.desktop
 
       runHook postInstall
     '';

From: "Squawkykaka" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/by-name/pa/pakku/package.nix
Date: Fri, 14 Mar 2025 22:16:42 +0000
Message-ID: <389959.patch.e8f1ca2be971@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/e8f1ca2be971b53cdd73716f7cf8dea2e78d44de
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 pkgs/by-name/pa/pakku/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index a6caeb2619dc..cab44df67a91 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -57,15 +57,14 @@ stdenv.mkDerivation {
       --zsh <($out/bin/pakku --generate-completion=zsh)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A multiplatform modpack manager for Minecraft: Java Edition. Create modpacks for CurseForge, Modrinth or both simultaneously";
     homepage = "https://github.com/juraj-hrivnak/Pakku";
-
-    sourceProvenance = with sourceTypes; [
+    sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
     ];
-    license = licenses.eupl12;
+    license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [ Squawkykaka ];
     mainProgram = "pakku";
     platforms = lib.platforms.all;

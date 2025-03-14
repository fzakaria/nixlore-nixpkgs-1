From: "George" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pakku: Add shell completions
Date: Fri, 14 Mar 2025 22:16:41 +0000
Message-ID: <389959.patch.605aa6000302@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/605aa6000302fb65016dbd449c09e7632ba60786
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pakku/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index 595f4f8c3af3..a6caeb2619dc 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gradle,
   makeWrapper,
+  installShellFiles,
   jdk17,
   pakku,
   jre,
@@ -49,8 +50,15 @@ stdenv.mkDerivation {
       --add-flags "-jar $out/share/pakku/pakku.jar"
   '';
 
+  postInstall = ''
+    installShellCompletion --cmd pakku \
+      --bash <($out/bin/pakku --generate-completion=bash) \
+      --fish <($out/bin/pakku --generate-completion=fish) \
+      --zsh <($out/bin/pakku --generate-completion=zsh)
+  '';
+
   meta = with lib; {
-    description = "A multiplatform modpack manager for Minecraft: Java Edition.";
+    description = "A multiplatform modpack manager for Minecraft: Java Edition. Create modpacks for CurseForge, Modrinth or both simultaneously";
     homepage = "https://github.com/juraj-hrivnak/Pakku";
 
     sourceProvenance = with sourceTypes; [
@@ -58,8 +66,8 @@ stdenv.mkDerivation {
       binaryBytecode
     ];
     license = licenses.eupl12;
+    maintainers = with lib.maintainers; [ Squawkykaka ];
     mainProgram = "pakku";
-    maintainers = [ maintainers.Squawkykaka ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }

From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] discord: remove `with lib;` from `meta`
Date: Sun, 13 Oct 2024 16:27:32 +0000
Message-ID: <348303.patch.2bc67ad3e81e@nixpkgs.nixlore.dev>
In-Reply-To: <348303@nixpkgs.nixlore.dev>
References: <348303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348303/commits/2bc67ad3e81e54bdcc39d77dd5bbd37958f6d713
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5627723fb1905c4da936a93fb16ea6ee0f648ba)
---
 .../networking/instant-messengers/discord/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 3d328281ef02..53c93340fe85 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -65,13 +65,13 @@ let
     srcs.${stdenv.hostPlatform.system}.${branch}
       or (throw "${stdenv.hostPlatform.system} not supported on ${branch}");
 
-  meta = with lib; {
+  meta = {
     description = "All-in-one cross-platform voice and text chat for gamers";
     downloadPage = "https://discordapp.com/download";
     homepage = "https://discordapp.com/";
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     mainProgram = "discord";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       artturin
       donteatoreo
       infinidoge
@@ -83,7 +83,7 @@ let
       "x86_64-darwin"
       "aarch64-darwin"
     ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
   package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
 

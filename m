From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cook-framework: use finalAttrs
Date: Sun, 03 Nov 2024 22:47:59 +0000
Message-ID: <353526.patch.7ca7d49f1643@nixpkgs.nixlore.dev>
In-Reply-To: <353526@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526/commits/7ca7d49f1643aed3f228e4e11a52423f851e8fea
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-framework/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cook-framework/package.nix b/pkgs/by-name/co/cook-framework/package.nix
index 8d8591750945..8a1364819af5 100644
--- a/pkgs/by-name/co/cook-framework/package.nix
+++ b/pkgs/by-name/co/cook-framework/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  buildGoModule,
+  buildGoModule2,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule2 (finalAttrs: {
   pname = "cook-framework";
   version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "glitchedgitz";
     repo = "cook";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-DK0kbvM11t64nGkrzThZgSruHTCHAPP374YPWmoM50g=";
   };
 
-  sourceRoot = "${src.name}/v2";
+  sourceRoot = "${finalAttrs.src.name}/v2";
 
   vendorHash = "sha256-VpNr06IiVKpMsJXzcKCuNfJ+T+zeA9dMBMp6jeCRgn8=";
 
@@ -24,9 +24,9 @@ buildGoModule rec {
   meta = {
     description = "Wordlist generator, splitter, merger, finder, saver for security researchers, bug bounty and hackers";
     homepage = "https://github.com/glitchedgitz/cook";
-    changelog = "https://github.com/glitchedgitz/cook/releases/tag/v${version}";
+    changelog = "https://github.com/glitchedgitz/cook/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "cook";
     maintainers = with lib.maintainers; [ tomasajt ];
   };
-}
+})

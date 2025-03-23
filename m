From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slacky: migrate to finalAttrs
Date: Sun, 23 Mar 2025 16:16:59 +0000
Message-ID: <392433.patch.7d370c8d05d8@nixpkgs.nixlore.dev>
In-Reply-To: <392433@nixpkgs.nixlore.dev>
References: <392433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392433/commits/7d370c8d05d836efdeb4dcb7e64675f3111a6b9a
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slacky/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 873b2154aa2e..65bfa61b1ee0 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -7,14 +7,14 @@
   makeDesktopItem,
   nix-update-script,
 }:
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "slacky";
   version = "0.0.5";
 
   src = fetchFromGitHub {
     owner = "andirsun";
     repo = "Slacky";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nDxmzZqi7xEe4hnY6iXJg+613lSKElWxvF3w8bRDW90=";
   };
 
@@ -58,10 +58,10 @@ buildNpmPackage rec {
   meta = {
     description = "Unofficial Slack desktop client for arm64 Linux";
     homepage = "https://github.com/andirsun/Slacky";
-    changelog = "https://github.com/andirsun/Slacky/releases/tag/v${version}";
+    changelog = "https://github.com/andirsun/Slacky/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ awwpotato ];
     platforms = [ "aarch64-linux" ];
     mainProgram = "slacky";
   };
-}
+})

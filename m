From: "Hustler One" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bump unl0kr to 2.0.3. Be warned that unl0kr is now part of BuffyBox and 2.0.3 is the latest version before migration.
Date: Wed, 04 Sep 2024 16:10:10 +0000
Message-ID: <339575.patch.682b17064d37@nixpkgs.nixlore.dev>
In-Reply-To: <339575@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575/commits/682b17064d3760bd9a8e21af349ecfcd096e8fcd
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hustler One <nine-ball@tutanota.com>
---
 pkgs/by-name/un/unl0kr/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
index 345a07ea9291..e04716c81b4a 100644
--- a/pkgs/by-name/un/unl0kr/package.nix
+++ b/pkgs/by-name/un/unl0kr/package.nix
@@ -14,17 +14,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unl0kr";
-  version = "2.0.0";
+  version = "unl0kr-2.0.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
-    owner = "cherrypicker";
-    repo = "unl0kr";
+    owner = "postmarketOS";
+    repo = "buffybox";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-KPP4Ol1GCAWqdQYlNtKQD/jx8A/xuHdvKjcocPMqWa0=";
+    hash = "sha256-Q7Omunv7stL9zKDrdDRGc2wrh0wNUdrroAAwk/RPXfE=";
   };
 
+  # This should be migrated to the new branch ASAP. This has to be changed and stuff
+
   nativeBuildInputs = [
     meson
     ninja
@@ -50,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Framebuffer-based disk unlocker for the initramfs based on LVGL";
     mainProgram = "unl0kr";
-    homepage = "https://gitlab.com/cherrypicker/unl0kr";
+    homepage = "https://gitlab.com/postmarketOS/buffybox";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ tomfitzhenry ];
     platforms = platforms.linux;

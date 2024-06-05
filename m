From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitty-themes: add passthru update script
Date: Wed, 05 Jun 2024 08:45:56 +0000
Message-ID: <317387.patch.e4551ca09f9b@nixpkgs.nixlore.dev>
In-Reply-To: <317387@nixpkgs.nixlore.dev>
References: <317387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317387/commits/e4551ca09f9b9155ff88a24835b82b94afb6e0e7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9509a3b68c62449dfcdf28a9d1364eb9ff04b09c)
---
 pkgs/applications/terminal-emulators/kitty/themes.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/kitty/themes.nix b/pkgs/applications/terminal-emulators/kitty/themes.nix
index 1e5ce0b3f402..ba4ba0756b61 100644
--- a/pkgs/applications/terminal-emulators/kitty/themes.nix
+++ b/pkgs/applications/terminal-emulators/kitty/themes.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
+, unstableGitUpdater
 }:
 
 stdenvNoCC.mkDerivation {
@@ -26,6 +27,10 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
   meta = {
     homepage = "https://github.com/kovidgoyal/kitty-themes";
     description = "Themes for the kitty terminal emulator";

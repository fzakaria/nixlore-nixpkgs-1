From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-icons: use nix-update-script instead of unstableGitUpdater
Date: Thu, 17 Oct 2024 15:23:05 +0000
Message-ID: <349303.patch.bc6e6d984742@nixpkgs.nixlore.dev>
In-Reply-To: <349303@nixpkgs.nixlore.dev>
References: <349303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349303/commits/bc6e6d9847423d78dcc25d507e5108d9a6e30351
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nix-update-script` instead of `unstableGitUpdater`,
Since upstream is now tagging their releases.
---
 pkgs/by-name/co/cosmic-icons/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 23031d56b9c5..3857050e8cab 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -4,7 +4,7 @@
 , just
 , pop-icon-theme
 , hicolor-icon-theme
-, unstableGitUpdater
+, nix-update-script
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "cosmic-icons";
@@ -32,7 +32,12 @@ stdenvNoCC.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
 
   meta = with lib; {
     description = "System76 Cosmic icon theme for Linux";

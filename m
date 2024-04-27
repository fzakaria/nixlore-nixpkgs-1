From: "mateusz.baczek@creotech.pl" <mateusz.baczek@creotech.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Rustdesk: fix desktop item not being created
Date: Sat, 27 Apr 2024 14:06:18 +0000
Message-ID: <307221.patch.a77b665dc805@nixpkgs.nixlore.dev>
In-Reply-To: <307221@nixpkgs.nixlore.dev>
References: <307221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307221/commits/a77b665dc8059c1daf17a3ab37102a8560ec279f
X-GitHub-Login: Wint3rmute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to copyDesktopItems not being present in nativeBuildInputs,
the desktop items for Rustdesk were not created.
---
 pkgs/applications/networking/remote/rustdesk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
index ed3027afe84b..d220b87f2a22 100644
--- a/pkgs/applications/networking/remote/rustdesk/default.nix
+++ b/pkgs/applications/networking/remote/rustdesk/default.nix
@@ -31,6 +31,7 @@
 , darwin
 , alsa-lib
 , makeDesktopItem
+, copyDesktopItems
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -83,6 +84,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   nativeBuildInputs = [
+    copyDesktopItems
     pkg-config
     rustPlatform.bindgenHook
     wrapGAppsHook

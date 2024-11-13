From: =?utf-8?q?Joaqu=C3=ADn_Tri=C3=B1anes?= <hi@joaquint.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nushellPlugins.net: fix updateScript
Date: Wed, 13 Nov 2024 12:29:13 +0000
Message-ID: <355657.patch.f421151c7922@nixpkgs.nixlore.dev>
In-Reply-To: <355657@nixpkgs.nixlore.dev>
References: <355657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355657/commits/f421151c79225622d3d5e29694be66cbe6cadc03
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/net.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
index 681b48666701..4b28ddf74b74 100644
--- a/pkgs/shells/nushell/plugins/net.nix
+++ b/pkgs/shells/nushell/plugins/net.nix
@@ -5,7 +5,7 @@
   stdenv,
   IOKit,
   CoreFoundation,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     IOKit
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Nushell plugin to list system network interfaces";

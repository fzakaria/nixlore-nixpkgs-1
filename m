From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] deadlock-mod-manager: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:20 +0000
Message-ID: <574150.patch.e93ec2881646@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/e93ec2881646e434d9f40c669d0522d56db5476f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 1411d8e1682f..5b2691e0cb91 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -242,7 +242,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=mod_manager::steam_manager::tests::set_steam_dir_rejects_invalid_directory"
   ];
 
-  postInstall = lib.optionalString withCef ''
+  postInstall = ''
+    install -Dm644 apps/desktop/src-tauri/dev.stormix.deadlock-mod-manager.metainfo.xml -t $out/share/metainfo
+  ''
+  + lib.optionalString withCef ''
     rm -f "$out/share/Deadlock Mod Manager/chrome-sandbox"
   '';
 

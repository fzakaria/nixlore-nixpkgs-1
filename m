From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cartridges: add passthru.updateScript
Date: Thu, 30 Nov 2023 07:26:09 +0000
Message-ID: <271129.patch.2fdabb54a207@nixpkgs.nixlore.dev>
In-Reply-To: <271129@nixpkgs.nixlore.dev>
References: <271129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271129/commits/2fdabb54a207db8d183042e0704ed7315cb7f06c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cartridges/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
index d03b382f1c2b..22364413c0f7 100644
--- a/pkgs/applications/misc/cartridges/default.nix
+++ b/pkgs/applications/misc/cartridges/default.nix
@@ -9,6 +9,7 @@
 , python3
 , stdenv
 , wrapGAppsHook4
+, nix-update-script
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cartridges";
@@ -40,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "A GTK4 + Libadwaita game launcher";
     longDescription = ''

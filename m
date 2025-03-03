From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] freetube: mark as broken on darwin
Date: Mon, 03 Mar 2025 09:19:19 +0000
Message-ID: <386652.patch.8a1ff6c8f050@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/8a1ff6c8f050691d57ac20cc2667637a0324d11e
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c684bfafbb898150ac1c336dacc30fe3fc41c9ca)
---
 pkgs/by-name/fr/freetube/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index c922587cb25d..a484795f0f1d 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -109,6 +109,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       alyaeanyx
       ryand56
     ];
+    badPlatforms = [
+      # output app is called "Electron.app" while derivation expects "FreeTube.app"
+      #see: https://github.com/NixOS/nixpkgs/pull/384596#issuecomment-2677141349
+      lib.systems.inspect.patterns.isDarwin
+    ];
     inherit (electron.meta) platforms;
     mainProgram = "freetube";
   };

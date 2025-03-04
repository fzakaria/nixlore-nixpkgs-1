From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] freetube: mark as broken on darwin
Date: Tue, 04 Mar 2025 06:11:02 +0000
Message-ID: <386915.patch.8a1ff6c8f050@nixpkgs.nixlore.dev>
In-Reply-To: <386915@nixpkgs.nixlore.dev>
References: <386915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386915/commits/8a1ff6c8f050691d57ac20cc2667637a0324d11e
X-GitHub-Login: blue7wings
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

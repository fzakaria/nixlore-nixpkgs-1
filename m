From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freetube: mark as broken on darwin
Date: Sun, 23 Feb 2025 19:55:49 +0000
Message-ID: <384596.patch.c684bfafbb89@nixpkgs.nixlore.dev>
In-Reply-To: <384596@nixpkgs.nixlore.dev>
References: <384596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384596/commits/c684bfafbb898150ac1c336dacc30fe3fc41c9ca
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetube/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index ba09ba8b59d4..b4002ae64ce1 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -110,6 +110,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ryand56
       sigmasquadron
     ];
+    badPlatforms = [
+      # output app is called "Electron.app" while derivation expects "FreeTube.app"
+      #see: https://github.com/NixOS/nixpkgs/pull/384596#issuecomment-2677141349
+      lib.systems.inspect.patterns.isDarwin
+    ];
     inherit (electron.meta) platforms;
     mainProgram = "freetube";
   };

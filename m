From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] birdwatcher: use nix-update-script
Date: Sat, 23 Nov 2024 17:02:31 +0000
Message-ID: <358500.patch.1f42163298cd@nixpkgs.nixlore.dev>
In-Reply-To: <358500@nixpkgs.nixlore.dev>
References: <358500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358500/commits/1f42163298cdcd2c0a16da2661337cdb4307dda3
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdwatcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/birdwatcher/package.nix b/pkgs/by-name/bi/birdwatcher/package.nix
index 9e2d04f2f7e1..21b1212c4216 100644
--- a/pkgs/by-name/bi/birdwatcher/package.nix
+++ b/pkgs/by-name/bi/birdwatcher/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   nixosTests,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -26,7 +26,7 @@ buildGoModule rec {
       inherit (nixosTests) birdwatcher;
     };
 
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {

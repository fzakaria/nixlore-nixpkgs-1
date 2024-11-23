From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alice-lg: use nix-update-script
Date: Sat, 23 Nov 2024 17:01:21 +0000
Message-ID: <358499.patch.16edd2ed345d@nixpkgs.nixlore.dev>
In-Reply-To: <358499@nixpkgs.nixlore.dev>
References: <358499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358499/commits/16edd2ed345ddb99552fe0733cd0ab0f34a0edd0
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-lg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alice-lg/package.nix b/pkgs/by-name/al/alice-lg/package.nix
index 500f41f39082..54dbef8f7377 100644
--- a/pkgs/by-name/al/alice-lg/package.nix
+++ b/pkgs/by-name/al/alice-lg/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   fetchYarnDeps,
   stdenv,
-  gitUpdater,
+  nix-update-script,
   yarn,
   nodejs,
   nixosTests,
@@ -83,7 +83,7 @@ buildGoModule rec {
 
   passthru = {
     tests = nixosTests.alice-lg;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {

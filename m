From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] rojo: remove `with lib` from meta
Date: Sat, 03 May 2025 15:41:20 +0000
Message-ID: <403942.patch.ca2fa1ccd73c@nixpkgs.nixlore.dev>
In-Reply-To: <403942@nixpkgs.nixlore.dev>
References: <403942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403942/commits/ca2fa1ccd73c1385caaade4a747df12f061863f2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rojo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index a0849be55e55..951d82f7c531 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
   # tests flaky on darwin on hydra
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  meta = with lib; {
+  meta = {
     description = "Project management tool for Roblox";
     mainProgram = "rojo";
     longDescription = ''
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://rojo.space";
     downloadPage = "https://github.com/rojo-rbx/rojo/releases/tag/v${version}";
     changelog = "https://github.com/rojo-rbx/rojo/raw/v${version}/CHANGELOG.md";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ wackbyte ];
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ wackbyte ];
   };
 }

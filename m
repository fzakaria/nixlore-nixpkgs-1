From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] navi: clean up
Date: Tue, 11 Feb 2025 18:22:12 +0000
Message-ID: <381239.patch.c53ceb3763dc@nixpkgs.nixlore.dev>
In-Reply-To: <381239@nixpkgs.nixlore.dev>
References: <381239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381239/commits/c53ceb3763dca398688c7ad12173a4bf1daa490c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navi/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/navi/package.nix b/pkgs/by-name/na/navi/package.nix
index 8dcb7c21e58d..ceb78187253c 100644
--- a/pkgs/by-name/na/navi/package.nix
+++ b/pkgs/by-name/na/navi/package.nix
@@ -18,8 +18,8 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "denisidoro";
     repo = "navi";
-    rev = "v${version}";
-    sha256 = "sha256-pqBTrHBvsuosyQqCnSiI3+pOe2J6XeIQ8dai+kTVFjc=";
+    tag = "v${version}";
+    hash = "sha256-pqBTrHBvsuosyQqCnSiI3+pOe2J6XeIQ8dai+kTVFjc=";
   };
 
   useFetchCargoVendor = true;
@@ -42,12 +42,12 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Interactive cheatsheet tool for the command-line and application launchers";
     homepage = "https://github.com/denisidoro/navi";
-    license = licenses.asl20;
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
     mainProgram = "navi";
-    maintainers = with maintainers; [ cust0dian ];
+    maintainers = with lib.maintainers; [ cust0dian ];
   };
 }

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-clasp: no with lib; in meta
Date: Thu, 27 Feb 2025 13:59:27 +0000
Message-ID: <385556.patch.33cd05cfa5bc@nixpkgs.nixlore.dev>
In-Reply-To: <385556@nixpkgs.nixlore.dev>
References: <385556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385556/commits/33cd05cfa5bc2e1ec58c93ff6dfdfc85a52e018a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-clasp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-clasp/package.nix b/pkgs/by-name/go/google-clasp/package.nix
index dbeac439dc87..2fd817bbc1d1 100644
--- a/pkgs/by-name/go/google-clasp/package.nix
+++ b/pkgs/by-name/go/google-clasp/package.nix
@@ -20,12 +20,12 @@ buildNpmPackage rec {
   # `npm run build` tries installing clasp globally
   npmBuildScript = [ "compile" ];
 
-  meta = with lib; {
+  meta = {
     description = "Develop Apps Script Projects locally";
     mainProgram = "clasp";
     homepage = "https://github.com/google/clasp#readme";
     changelog = "https://github.com/google/clasp/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ natsukium ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
   };
 }

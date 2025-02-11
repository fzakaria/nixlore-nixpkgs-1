From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xnec2c: remove use of with lib;
Date: Tue, 11 Feb 2025 16:40:40 +0000
Message-ID: <381218.patch.00c05c84d949@nixpkgs.nixlore.dev>
In-Reply-To: <381218@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218/commits/00c05c84d9499de1f1f8df2c8da750454d9c4ede
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnec2c/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index 7e6e13526de7..4e877ab95eda 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -34,13 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
     lapack
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.xnec2c.org/";
     description = "Graphical antenna simulation";
     mainProgram = "xnec2c";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ mvs ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ mvs ];
+    platforms = lib.platforms.unix;
 
     # Darwin support likely to be fixed upstream in the next release
     broken = stdenv.hostPlatform.isDarwin;

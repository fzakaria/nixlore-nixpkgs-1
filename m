From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lpcnetfreedv: remove use of with lib;
Date: Fri, 14 Feb 2025 11:32:17 +0000
Message-ID: <382015.patch.9e1a6426bf2f@nixpkgs.nixlore.dev>
In-Reply-To: <382015@nixpkgs.nixlore.dev>
References: <382015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382015/commits/9e1a6426bf2fcdeaf0cf28be2c3279860cac81c2
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpcnetfreedv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lp/lpcnetfreedv/package.nix b/pkgs/by-name/lp/lpcnetfreedv/package.nix
index 37d40ebada4e..a4c37279f2ee 100644
--- a/pkgs/by-name/lp/lpcnetfreedv/package.nix
+++ b/pkgs/by-name/lp/lpcnetfreedv/package.nix
@@ -36,11 +36,11 @@ stdenv.mkDerivation {
     extraArgs = [ "--version=branch" ];
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://freedv.org/";
     description = "Experimental Neural Net speech coding for FreeDV";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ mvs ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mvs ];
+    platforms = lib.platforms.all;
   };
 }

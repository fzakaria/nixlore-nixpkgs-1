From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] postfixadmin: use `meta = with lib; {`
Date: Fri, 06 Dec 2024 17:45:43 +0000
Message-ID: <362517.patch.e5b97412ba5d@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/e5b97412ba5dade9fe6d9373ea264229df6266b2
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfixadmin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index 11b9a150b815..b7b6e69feb4d 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -24,11 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = { inherit (nixosTests) postfixadmin; };
 
-  meta = {
+  meta = with lib; {
     description = "Web based virtual user administration interface for Postfix mail servers";
     homepage = "https://postfixadmin.sourceforge.io/";
-    maintainers = with lib.maintainers; [ globin ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
+    maintainers = with maintainers; [ globin ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
   };
 })

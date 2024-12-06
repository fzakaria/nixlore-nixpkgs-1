From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] postfixadmin: downgrade `meta.platforms` to *unix except darwin*
Date: Fri, 06 Dec 2024 17:45:44 +0000
Message-ID: <362517.patch.c65a74caf6a6@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/c65a74caf6a62fe57f1bba38a61425adf38658d4
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the package uses `/etc` and `/var/cache`
---
 pkgs/by-name/po/postfixadmin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index b7b6e69feb4d..e766003d1b34 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://postfixadmin.sourceforge.io/";
     maintainers = with maintainers; [ globin ];
     license = licenses.gpl2Plus;
-    platforms = platforms.all;
+    platforms = lib.subtractLists platforms.darwin platforms.unix; # There is no /var/cache/ on MacOS
   };
 })

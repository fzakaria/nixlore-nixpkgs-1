From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] squawk: format
Date: Mon, 16 Dec 2024 19:16:28 +0000
Message-ID: <365668.patch.dce2ead662cd@nixpkgs.nixlore.dev>
In-Reply-To: <365668@nixpkgs.nixlore.dev>
References: <365668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365668/commits/dce2ead662cda80c3f14808b5535fd808e477a36
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawk/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
index f40ab2c2957e..09cda586f299 100644
--- a/pkgs/by-name/sq/squawk/package.nix
+++ b/pkgs/by-name/sq/squawk/package.nix
@@ -9,7 +9,6 @@
   rustPlatform,
   stdenv,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "squawk";
   version = "1.0.0";
@@ -50,11 +49,11 @@ rustPlatform.buildRustPackage rec {
     "--skip=parse::tests::test_parse_sql_query_json"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Linter for PostgreSQL, focused on migrations";
-    homepage = "https://squawkhq.com/";
+    homepage = "https://squawkhq.com";
     changelog = "https://github.com/sbdchd/squawk/blob/v${version}/CHANGELOG.md";
-    license = licenses.gpl3Only;
+    license = with lib.licenses; [ gpl3Only ];
     maintainers = with lib.maintainers; [ andrewsmith ];
   };
 }

From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.snipe-it: fix test
Date: Fri, 11 Oct 2024 13:48:31 +0000
Message-ID: <347933.patch.1980973564bd@nixpkgs.nixlore.dev>
In-Reply-To: <347933@nixpkgs.nixlore.dev>
References: <347933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347933/commits/1980973564bd4c7d08f53f5732ba8fec08625090
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/snipe-it.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/snipe-it.nix b/nixos/tests/web-apps/snipe-it.nix
index 123d7742056b..b04bd516831c 100644
--- a/nixos/tests/web-apps/snipe-it.nix
+++ b/nixos/tests/web-apps/snipe-it.nix
@@ -65,7 +65,9 @@ in {
     with subtest("Circumvent the pre-flight setup by just writing some settings into the database ourself"):
         snipeit.succeed(
             """
-            mysql -D ${nodes.snipeit.services.snipe-it.database.name} -e "INSERT INTO settings (id, user_id, site_name) VALUES ('1', '1', '${siteName}');"
+            mysql -D ${nodes.snipeit.services.snipe-it.database.name} -e "
+            INSERT INTO settings (id, site_name, login_remote_user_custom_logout_url, login_remote_user_header_name)
+            VALUES ('1', '${siteName}', 'https://whatever.invalid', 'whatever');"
             """
         )
 

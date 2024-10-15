From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.snipe-it: fix test
Date: Tue, 15 Oct 2024 07:12:20 +0000
Message-ID: <348708.patch.7cc5975c446e@nixpkgs.nixlore.dev>
In-Reply-To: <348708@nixpkgs.nixlore.dev>
References: <348708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348708/commits/7cc5975c446e8c4c2e79718a4047f1ee8aa462a9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 209b7f634b4acef930ac39acc146dc0c4c4b04f3)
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
 

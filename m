From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: add example for `database.passwordFile`
Date: Sat, 12 Oct 2024 22:56:41 +0000
Message-ID: <348166.patch.7467f7d59f13@nixpkgs.nixlore.dev>
In-Reply-To: <348166@nixpkgs.nixlore.dev>
References: <348166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348166/commits/7467f7d59f136ebe0771212e3e80b581fdb95d5b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/roundcube.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 1a9a3bdf26b9..337734488e31 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -55,7 +55,12 @@ in
         default = "";
       };
       passwordFile = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
+        example = lib.literalExpression ''
+          pkgs.writeText "roundcube-postgres-passwd.txt" '''
+            hostname:port:database:username:password
+          '''
+        '';
         description = ''
           Password file for the postgresql connection.
           Must be formatted according to PostgreSQL .pgpass standard (see https://www.postgresql.org/docs/current/libpq-pgpass.html)

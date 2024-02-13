From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ferretdb: disable telemetry by default
Date: Tue, 13 Feb 2024 09:57:04 +0000
Message-ID: <288493.patch.08f182057f4a@nixpkgs.nixlore.dev>
In-Reply-To: <288493@nixpkgs.nixlore.dev>
References: <288493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288493/commits/08f182057f4afd81381c344e3e3b02101463e58e
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/ferretdb.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
index bc213095a91e..00d28986b532 100644
--- a/nixos/modules/services/databases/ferretdb.nix
+++ b/nixos/modules/services/databases/ferretdb.nix
@@ -39,6 +39,16 @@ in
               default = "postgres://ferretdb@localhost/ferretdb?host=/run/postgresql";
               description = "PostgreSQL URL for 'pg' handler";
             };
+
+            FERRETDB_TELEMETRY = lib.mkOption {
+              type = lib.types.enum [ "enable" "disable" ];
+              default = "disable";
+              description = ''
+                Enable or disable basic telemetry.
+
+                See <https://docs.ferretdb.io/telemetry/> for more information.
+              '';
+            };
           };
         };
         example = {

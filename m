From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] replace some genJqSecretsReplacementSnippet usages
Date: Fri, 19 Jul 2024 16:06:44 +0000
Message-ID: <328472.patch.f8bf4239ed3d@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/f8bf4239ed3ddb4131ad42fdce93172d678a8e5e
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 42 ++++++++++++++------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 1f47dba411ac..cbfa67dbc7c1 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1384,23 +1384,23 @@ in {
               | from_entries
             }' >'${cfg.statePath}/config/database.yml'
 
-            ${utils.genJqSecretsReplacementSnippet
-                gitlabConfig
-                "${cfg.statePath}/config/gitlab.yml"
-            }
-
-            rm -f '${cfg.statePath}/config/secrets.yml'
-
-            secret="$(<'${cfg.secrets.secretFile}')"
-            db="$(<'${cfg.secrets.dbFile}')"
-            otp="$(<'${cfg.secrets.otpFile}')"
-            jws="$(<'${cfg.secrets.jwsFile}')"
-            export secret db otp jws
-            jq -n '{production: {secret_key_base: $ENV.secret,
-                    otp_key_base: $ENV.otp,
-                    db_key_base: $ENV.db,
-                    openid_connect_signing_key: $ENV.jws}}' \
-               > '${cfg.statePath}/config/secrets.yml'
+            ${utils.genConfigOutOfBand {
+              config = gitlabConfig;
+              configLocation = "${cfg.statePath}/config/gitlab.yml";
+              generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+            }}
+
+            ${utils.genConfigOutOfBand {
+              config.production = {
+                secret_key_base._secret = cfg.secrets.secretFile;
+                otp_key_base._secret = cfg.secrets.otpFile;
+                db_key_base._secret = cfg.secrets.dbFile;
+                openid_connect_signing_key._secret = cfg.secrets.jwsFile;
+              };
+              configLocation = "${cfg.statePath}/config/secrets.yml";
+              sourceField = "_secret";
+              generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.json {});
+            }}
           )
 
           # We remove potentially broken links to old gitlab-shell versions
@@ -1600,9 +1600,11 @@ in {
           set -o errexit -o pipefail -o nounset
           shopt -s dotglob nullglob inherit_errexit
 
-          ${utils.genJqSecretsReplacementSnippet
-              cfg.workhorse.config
-              "${cfg.statePath}/config/gitlab-workhorse.json"}
+          ${utils.genConfigOutOfBand {
+            config = cfg.workhorse.config;
+            configLocation = "${cfg.statePath}/config/gitlab-workhorse.json";
+            generator = utils.genConfigOutOfBandFormatAdapter (pkgs.formats.yaml {});
+          }}
 
           json2toml "${cfg.statePath}/config/gitlab-workhorse.json" "${cfg.statePath}/config/gitlab-workhorse.toml"
           rm "${cfg.statePath}/config/gitlab-workhorse.json"

From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] update filebeat
Date: Fri, 19 Jul 2024 16:06:45 +0000
Message-ID: <328472.patch.fda72ae73b6b@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/fda72ae73b6b0d0c76f38850dc4d94be0f1e42bc
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/filebeat.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
index 57e0c6073578..b1918526cebf 100644
--- a/nixos/modules/services/logging/filebeat.nix
+++ b/nixos/modules/services/logging/filebeat.nix
@@ -229,10 +229,11 @@ in
 
           umask u=rwx,g=,o=
 
-          ${utils.genJqSecretsReplacementSnippet
-              cfg.settings
-              "/var/lib/filebeat/filebeat.yml"
-           }
+          ${utils.genConfigOutOfBand {
+              config = cfg.settings;
+              configLocation = "/var/lib/filebeat/filebeat.yml";
+              generator = utils.genConfigOutOfBandFormatAdapter json;
+          }}
         '';
         ExecStart = ''
           ${cfg.package}/bin/filebeat -e \

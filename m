From: "Leon Vack" <dev@lgcl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alertmanager: add additional docs about envsubst
Date: Thu, 21 Nov 2024 13:21:18 +0000
Message-ID: <357901.patch.054691fe548e@nixpkgs.nixlore.dev>
In-Reply-To: <357901@nixpkgs.nixlore.dev>
References: <357901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357901/commits/054691fe548e90fccc474b61635b5a84d14fcec7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables in the alertmanager config are substituted using
envsubst. It is therefore necessary to escape $ as $$ in the config, if it
should be preserved.

(cherry picked from commit 11f45c83621f8169f1c0dba8462196903697b0f1)
---
 .../modules/services/monitoring/prometheus/alertmanager.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index f40ac3c9138f..7e53ca04cb39 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -51,6 +51,9 @@ in {
         default = null;
         description = ''
           Alertmanager configuration as nix attribute set.
+
+          The contents of the resulting config file are processed using envsubst.
+          `$` needs to be escaped as `$$` to be preserved.
         '';
       };
 
@@ -62,6 +65,9 @@ in {
           defines the text that is written to alertmanager.yml. If null, the
           contents of alertmanager.yml is generated from the structured config
           options.
+
+          The contents of the resulting config file are processed using envsubst.
+          `$` needs to be escaped as `$$` to be preserved.
         '';
       };
 

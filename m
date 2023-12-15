From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: fix proper hostname handling
Date: Fri, 15 Dec 2023 22:43:25 +0000
Message-ID: <274560.patch.722ad5aa9a5d@nixpkgs.nixlore.dev>
In-Reply-To: <274560@nixpkgs.nixlore.dev>
References: <274560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274560/commits/722ad5aa9a5d0edfa284b4e6450018311b989558
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ipa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 69a670cd5e4a..c5f84560c7ba 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -135,7 +135,7 @@ in {
         realm = ${cfg.realm}
         domain = ${cfg.domain}
         server = ${cfg.server}
-        host = ${config.networking.hostName}
+        host = ${config.networking.fqdn}
         xmlrpc_uri = https://${cfg.server}/ipa/xml
         enable_ra = True
       '';
@@ -210,7 +210,7 @@ in {
 
       ipa_domain = ${cfg.domain}
       ipa_server = _srv_, ${cfg.server}
-      ipa_hostname = ${config.networking.hostName}.${cfg.domain}
+      ipa_hostname = ${config.networking.fqdn}
 
       cache_credentials = ${pyBool cfg.cacheCredentials}
       krb5_store_password_if_offline = ${pyBool cfg.offlinePasswords}

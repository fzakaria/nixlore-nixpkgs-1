From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/nginx: not "before" ACME certs using DNS validation"
Date: Sat, 15 Feb 2025 19:43:56 +0000
Message-ID: <382401.patch.e8929b5bb67e@nixpkgs.nixlore.dev>
In-Reply-To: <382401@nixpkgs.nixlore.dev>
References: <382401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382401/commits/e8929b5bb67ebfec8ff82d3029cc1607abed1384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 03122b43c8380bc8671640e5bbd1aa9fec938b5e.

Consider the following setup:

* a.example.com uses the HTTP-01 challenge.
* b.example.com uses the DNS-01 challenge (and creates a wildcard cert
  for *.b.example.com).

This results in the following dependency cycle:

    ┌──────────────────┐    ┌─────────────────────┐
    │acme-b.example.com│◄───┼acme-account-X.target│
    └─────┬────────────┘    └───────▲─────────────┘
	  │                         │
	  │                         │
    ┌─────▼───────┐         ┌───────┼──────────┐
    │nginx.service┼─────────►acme-a.example.com│
    └─────────────┘         └──────────────────┘

* `acme-account-X.target` runs *after* `acme-a.example.com`
  (this is the "leader", i.e the cert that gets created first
  without other challenges in parallel to create the LE account
  without a race condition).

* `acme-account-X.target` is scheduled to be reached *before*
  `acme-b.example.com`.

* Because of the change I'm suggesting to revert, `acme-a.example.com`
  and `acme-b.example.com` are scheduled after/before `nginx` which
  is the reason for this cycle.

  This is only the case if the "leader" ACME unit (i.e. the cert for the
  first host - alphabetically sorted) is using the HTTP-01 challenge.

When all these units are started in one transaction (e.g. when
`multi-user.target` is started), this cycle gets noticed by systemd.
---
 .../services/web-servers/nginx/default.nix    | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7bf52b43f3f7..1a7065a14ba7 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -7,9 +7,7 @@ let
   inherit (config.security.acme) certs;
   vhostsConfigs = mapAttrsToList (vhostName: vhostConfig: vhostConfig) virtualHosts;
   acmeEnabledVhosts = filter (vhostConfig: vhostConfig.enableACME || vhostConfig.useACMEHost != null) vhostsConfigs;
-  vhostCertNames = unique (map (hostOpts: hostOpts.certName) acmeEnabledVhosts);
-  dependentCertNames = filter (cert: certs.${cert}.dnsProvider == null) vhostCertNames; # those that might depend on the HTTP server
-  independentCertNames = filter (cert: certs.${cert}.dnsProvider != null) vhostCertNames; # those that don't depend on the HTTP server
+  dependentCertNames = unique (map (hostOpts: hostOpts.certName) acmeEnabledVhosts);
   virtualHosts = mapAttrs (vhostName: vhostConfig:
     let
       serverName = if vhostConfig.serverName != null
@@ -1214,8 +1212,8 @@ in
     ] ++ map (name: mkCertOwnershipAssertion {
       cert = config.security.acme.certs.${name};
       groups = config.users.groups;
-      services = [ config.systemd.services.nginx ] ++ lib.optional (cfg.enableReload || vhostCertNames != []) config.systemd.services.nginx-config-reload;
-    }) vhostCertNames;
+      services = [ config.systemd.services.nginx ] ++ lib.optional (cfg.enableReload || dependentCertNames != []) config.systemd.services.nginx-config-reload;
+    }) dependentCertNames;
 
     services.nginx.additionalModules = optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
       ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
@@ -1239,10 +1237,8 @@ in
     systemd.services.nginx = {
       description = "Nginx Web Server";
       wantedBy = [ "multi-user.target" ];
-      wants = concatLists (map (certName: [ "acme-finished-${certName}.target" ]) vhostCertNames);
-      after = [ "network.target" ]
-        ++ map (certName: "acme-selfsigned-${certName}.service") vhostCertNames
-        ++ map (certName: "acme-${certName}.service") independentCertNames; # avoid loading self-signed key w/ real cert, or vice-versa
+      wants = concatLists (map (certName: [ "acme-finished-${certName}.target" ]) dependentCertNames);
+      after = [ "network.target" ] ++ map (certName: "acme-selfsigned-${certName}.service") dependentCertNames;
       # Nginx needs to be started in order to be able to request certificates
       # (it's hosting the acme challenge after all)
       # This fixes https://github.com/NixOS/nixpkgs/issues/81842
@@ -1320,9 +1316,9 @@ in
     # which allows the acme-finished-$cert.target to signify the successful updating
     # of certs end-to-end.
     systemd.services.nginx-config-reload = let
-      sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
-      sslTargets = map (certName: "acme-finished-${certName}.target") vhostCertNames;
-    in mkIf (cfg.enableReload || vhostCertNames != []) {
+      sslServices = map (certName: "acme-${certName}.service") dependentCertNames;
+      sslTargets = map (certName: "acme-finished-${certName}.target") dependentCertNames;
+    in mkIf (cfg.enableReload || sslServices != []) {
       wants = optionals cfg.enableReload [ "nginx.service" ];
       wantedBy = sslServices ++ [ "multi-user.target" ];
       # Before the finished targets, after the renew services.
@@ -1334,7 +1330,7 @@ in
       # Block reloading if not all certs exist yet.
       # Happens when config changes add new vhosts/certs.
       unitConfig = {
-        ConditionPathExists = optionals (sslServices != []) (map (certName: certs.${certName}.directory + "/fullchain.pem") vhostCertNames);
+        ConditionPathExists = optionals (sslServices != []) (map (certName: certs.${certName}.directory + "/fullchain.pem") dependentCertNames);
         # Disable rate limiting for this, because it may be triggered quickly a bunch of times
         # if a lot of certificates are renewed in quick succession. The reload itself is cheap,
         # so even doing a lot of them in a short burst is fine.

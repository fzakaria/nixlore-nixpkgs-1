From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/web-servers: remove "reload" services in favor of ACME postRun
Date: Fri, 06 Dec 2024 03:18:01 +0000
Message-ID: <362296.patch.25707220c92a@nixpkgs.nixlore.dev>
In-Reply-To: <362296@nixpkgs.nixlore.dev>
References: <362296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362296/commits/25707220c92ad1ac54140182e1975b69483308a2
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `reloadServices` instead of custom logic. Avoids reloading when
certs didn't change.
Also fixes issue I had with reload timing out on system rebuild.
---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 .../web-servers/apache-httpd/default.nix      | 46 +++++--------------
 .../services/web-servers/nginx/default.nix    | 45 +++++-------------
 .../modules/services/web-servers/pomerium.nix | 21 ++-------
 nixos/tests/acme.nix                          | 13 ++----
 nixos/tests/nginx.nix                         | 20 +++++---
 6 files changed, 44 insertions(+), 103 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 0a36bf78d52d..c8ee23e0fb04 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -66,6 +66,8 @@
 
 - `gkraken` software and `hardware.gkraken.enable` option have been removed, use `coolercontrol` via `programs.coolercontrol.enable` option instead.
 
+- `{httpd,nginx,pomerium}-config-reload.service` have been removed in favor of using `security.acme.certs.*.reloadServices` for the relevant certs.
+
 - `nodePackages.ganache` has been removed, as the package has been deprecated by upstream.
 
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 1ac86c1a5c1d..4f51e82b72c8 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -645,7 +645,7 @@ in
     ] ++ map (name: mkCertOwnershipAssertion {
       cert = config.security.acme.certs.${name};
       groups = config.users.groups;
-      services = [ config.systemd.services.httpd ] ++ lib.optional (vhostCertNames != []) config.systemd.services.httpd-config-reload;
+      services = [ config.systemd.services.httpd ];
     }) vhostCertNames;
 
     warnings =
@@ -665,10 +665,9 @@ in
       wwwrun.gid = config.ids.gids.wwwrun;
     };
 
-    security.acme.certs = let
-      acmePairs = map (hostOpts: let
+    security.acme.certs = lib.mkMerge (map (hostOpts: let
         hasRoot = hostOpts.acmeRoot != null;
-      in nameValuePair hostOpts.hostName {
+      in { ${hostOpts.hostName} = {
         group = mkDefault cfg.group;
         # if acmeRoot is null inherit config.security.acme
         # Since config.security.acme.certs.<cert>.webroot's own default value
@@ -680,9 +679,14 @@ in
         # Use the vhost-specific email address if provided, otherwise let
         # security.acme.email or security.acme.certs.<cert>.email be used.
         email = mkOverride 2000 (if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr);
+      };
       # Filter for enableACME-only vhosts. Don't want to create dud certs
-      }) (filter (hostOpts: hostOpts.useACMEHost == null) acmeEnabledVhosts);
-    in listToAttrs acmePairs;
+    }) (filter (vhostConfig: vhostConfig.useACMEHost == null) acmeEnabledVhosts)
+    ++ map (certName: {
+      ${certName} = {
+        reloadServices = [ "httpd.service" ];
+      };
+    }) vhostCertNames);
 
     # httpd requires a stable path to the configuration file for reloads
     environment.etc."httpd/httpd.conf".source = cfg.configFile;
@@ -747,7 +751,7 @@ in
         ];
 
     systemd.services.httpd = {
-        description = "Apache HTTPD";
+        description = "Apache HTTP Daemon";
         wantedBy = [ "multi-user.target" ];
         wants = concatLists (map (certName: [ "acme-finished-${certName}.target" ]) vhostCertNames);
         after = [ "network.target" ]
@@ -787,33 +791,5 @@ in
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
         };
       };
-
-    # postRun hooks on cert renew can't be used to restart Apache since renewal
-    # runs as the unprivileged acme user. sslTargets are added to wantedBy + before
-    # which allows the acme-finished-$cert.target to signify the successful updating
-    # of certs end-to-end.
-    systemd.services.httpd-config-reload = let
-      sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
-      sslTargets = map (certName: "acme-finished-${certName}.target") vhostCertNames;
-    in mkIf (vhostCertNames != []) {
-      wantedBy = sslServices ++ [ "multi-user.target" ];
-      # Before the finished targets, after the renew services.
-      # This service might be needed for HTTP-01 challenges, but we only want to confirm
-      # certs are updated _after_ config has been reloaded.
-      before = sslTargets;
-      after = sslServices;
-      restartTriggers = [ cfg.configFile ];
-      # Block reloading if not all certs exist yet.
-      # Happens when config changes add new vhosts/certs.
-      unitConfig.ConditionPathExists = map (certName: certs.${certName}.directory + "/fullchain.pem") vhostCertNames;
-      serviceConfig = {
-        Type = "oneshot";
-        TimeoutSec = 60;
-        ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active httpd.service";
-        ExecStartPre = "${pkg}/bin/httpd -f /etc/httpd/httpd.conf -t";
-        ExecStart = "/run/current-system/systemd/bin/systemctl reload httpd.service";
-      };
-    };
-
   };
 }
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 922df1ea03ab..e070d221c365 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1213,7 +1213,7 @@ in
     ] ++ map (name: mkCertOwnershipAssertion {
       cert = config.security.acme.certs.${name};
       groups = config.users.groups;
-      services = [ config.systemd.services.nginx ] ++ lib.optional (cfg.enableReload || vhostCertNames != []) config.systemd.services.nginx-config-reload;
+      services = [ config.systemd.services.nginx ];
     }) vhostCertNames;
 
     services.nginx.additionalModules = optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
@@ -1246,6 +1246,7 @@ in
       # (it's hosting the acme challenge after all)
       # This fixes https://github.com/NixOS/nixpkgs/issues/81842
       before = map (certName: "acme-${certName}.service") dependentCertNames;
+      reloadTriggers = optionals cfg.enableReload [ configFile ];
       stopIfChanged = false;
       preStart = ''
         ${cfg.preStart}
@@ -1314,38 +1315,9 @@ in
       source = configFile;
     };
 
-    # This service waits for all certificates to be available
-    # before reloading nginx configuration.
-    # sslTargets are added to wantedBy + before
-    # which allows the acme-finished-$cert.target to signify the successful updating
-    # of certs end-to-end.
-    systemd.services.nginx-config-reload = let
-      sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
-      sslTargets = map (certName: "acme-finished-${certName}.target") vhostCertNames;
-    in mkIf (cfg.enableReload || vhostCertNames != []) {
-      wants = optionals cfg.enableReload [ "nginx.service" ];
-      wantedBy = sslServices ++ [ "multi-user.target" ];
-      # Before the finished targets, after the renew services.
-      # This service might be needed for HTTP-01 challenges, but we only want to confirm
-      # certs are updated _after_ config has been reloaded.
-      before = sslTargets;
-      after = sslServices;
-      restartTriggers = optionals cfg.enableReload [ configFile ];
-      # Block reloading if not all certs exist yet.
-      # Happens when config changes add new vhosts/certs.
-      unitConfig.ConditionPathExists = optionals (sslServices != []) (map (certName: certs.${certName}.directory + "/fullchain.pem") vhostCertNames);
-      serviceConfig = {
-        Type = "oneshot";
-        TimeoutSec = 60;
-        ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active nginx.service";
-        ExecStart = "/run/current-system/systemd/bin/systemctl reload nginx.service";
-      };
-    };
-
-    security.acme.certs = let
-      acmePairs = map (vhostConfig: let
+    security.acme.certs = lib.mkMerge (map (vhostConfig: let
         hasRoot = vhostConfig.acmeRoot != null;
-      in nameValuePair vhostConfig.serverName {
+      in { ${vhostConfig.serverName} = {
         group = mkDefault cfg.group;
         # if acmeRoot is null inherit config.security.acme
         # Since config.security.acme.certs.<cert>.webroot's own default value
@@ -1354,9 +1326,14 @@ in
         # Also nudge dnsProvider to null in case it is inherited
         dnsProvider = mkOverride (if hasRoot then 1000 else 2000) null;
         extraDomainNames = vhostConfig.serverAliases;
+      };
       # Filter for enableACME-only vhosts. Don't want to create dud certs
-      }) (filter (vhostConfig: vhostConfig.useACMEHost == null) acmeEnabledVhosts);
-    in listToAttrs acmePairs;
+    }) (filter (vhostConfig: vhostConfig.useACMEHost == null) acmeEnabledVhosts)
+    ++ map (certName: {
+      ${certName} = {
+        reloadServices = [ "nginx.service" ];
+      };
+    }) vhostCertNames);
 
     users.users = optionalAttrs (cfg.user == "nginx") {
       nginx = {
diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
index 441475f91ce6..b28184a4961e 100644
--- a/nixos/modules/services/web-servers/pomerium.nix
+++ b/nixos/modules/services/web-servers/pomerium.nix
@@ -111,24 +111,9 @@ in
       };
     };
 
-    # postRun hooks on cert renew can't be used to restart Nginx since renewal
-    # runs as the unprivileged acme user. sslTargets are added to wantedBy + before
-    # which allows the acme-finished-$cert.target to signify the successful updating
-    # of certs end-to-end.
-    systemd.services.pomerium-config-reload = mkIf (cfg.useACMEHost != null) {
-      # TODO(lukegb): figure out how to make config reloading work with credentials.
-
-      wantedBy = [ "acme-finished-${cfg.useACMEHost}.target" "multi-user.target" ];
-      # Before the finished targets, after the renew services.
-      before = [ "acme-finished-${cfg.useACMEHost}.target" ];
-      after = [ "acme-${cfg.useACMEHost}.service" ];
-      # Block reloading if not all certs exist yet.
-      unitConfig.ConditionPathExists = [ "${config.security.acme.certs.${cfg.useACMEHost}.directory}/fullchain.pem" ];
-      serviceConfig = {
-        Type = "oneshot";
-        TimeoutSec = 60;
-        ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active pomerium.service";
-        ExecStart = "/run/current-system/systemd/bin/systemctl --no-block restart pomerium.service";
+    security.acme.certs = mkIf (cfg.useACMEHost != null) {
+      ${cfg.useACMEHost} = {
+        reloadServices = [ "pomerium.service" ];
       };
     };
   });
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 308032cccc45..110927887c8d 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -108,12 +108,6 @@
             };
           });
         };
-
-        # Used to determine if service reload was triggered
-        systemd.targets."test-renew-${server}" = {
-          wants = [ "acme-${server}-http.example.test.service" ];
-          after = [ "acme-${server}-http.example.test.service" "${server}-config-reload.service" ];
-        };
       }
       specialConfig
       extraConfig
@@ -650,7 +644,7 @@ in {
               f"test $(stat -L -c '%a %U %G' /var/lib/acme/a.example.test/*.pem | tee /dev/stderr | grep '640 acme {group}' | wc -l) -eq 5"
           )
           # Will succeed if nginx can load the certs
-          webserver.succeed("systemctl start nginx-config-reload.service")
+          webserver.succeed("systemctl reload nginx.service")
 
       with subtest("Correctly implements OCSP stapling"):
           switch_to(webserver, "ocsp_stapling")
@@ -739,8 +733,9 @@ in {
               webserver.succeed(f"systemctl clean acme-{test_domain}.service --what=state")
               webserver.succeed(f"systemctl start acme-selfsigned-{test_domain}.service")
               check_issuer(webserver, test_domain, "minica")
-              webserver.succeed(f"systemctl start {server}-config-reload.service")
-              webserver.succeed(f"systemctl start test-renew-{server}.target")
+              webserver.succeed(f"systemctl reload {server}.service")
+              check_issuer(webserver, test_domain, "minica")
+              webserver.succeed(f"systemctl start acme-{test_domain}.service")
               check_issuer(webserver, test_domain, "pebble")
               check_connection(client, test_domain)
 
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 8b1f921ec520..8750c190d90c 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -126,12 +126,18 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         webserver.fail(
             "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
         )
-        webserver.succeed("[[ $(systemctl is-failed nginx-config-reload) == failed ]]")
-        webserver.succeed("[[ $(systemctl is-failed nginx) == active ]]")
-        # just to make sure operation is idempotent. During development I had a situation
-        # when first time it shows error, but stops showing it on subsequent rebuilds
-        webserver.fail(
-            "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
-        )
+        webserver.succeed("[[ $(systemctl is-active nginx) == active ]]")
+        webserver.fail("systemctl reload nginx.service")
+        webserver.succeed("[[ $(systemctl is-active nginx) == active ]]")
+
+        # TODO: make `reloadTriggers` idempotent
+        #       Would be a change to `switch-to-configuration[-ng]` so it taints services
+        #       who's reload failed, and retries on next activation if the service didn't
+        #       change (in addition to normal reload/restart logic).
+        # # just to make sure operation is idempotent. During development I had a situation
+        # # when first time it shows error, but stops showing it on subsequent rebuilds
+        # webserver.succeed(
+        #     "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
+        # )
   '';
 })

From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] nixos/services.invoiceplane: fmt
Date: Sun, 29 Dec 2024 20:55:41 +0000
Message-ID: <369234.patch.7b3a75a4ed0f@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/7b3a75a4ed0f79cc741a2d1959fc21385544e006
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/invoiceplane.nix        | 300 +++++++++---------
 1 file changed, 151 insertions(+), 149 deletions(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index d754e5d410a0..744468b56cf9 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -275,174 +275,176 @@ in
   };
 
   # implementation
-  config = lib.mkIf (eachSite != { }) (lib.mkMerge [
-    {
+  config = lib.mkIf (eachSite != { }) (
+    lib.mkMerge [
+      {
 
-      assertions = lib.flatten (
-        lib.mapAttrsToList (hostName: cfg: [
-          {
-            assertion = cfg.database.createLocally -> cfg.database.user == user;
-            message = ''services.invoiceplane.sites."${hostName}".database.user must be ${user} if the database is to be automatically provisioned'';
-          }
-          {
-            assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
-            message = ''services.invoiceplane.sites."${hostName}".database.passwordFile cannot be specified if services.invoiceplane.sites."${hostName}".database.createLocally is set to true.'';
-          }
-          {
-            assertion = cfg.cron.enable -> cfg.cron.key != null;
-            message = ''services.invoiceplane.sites."${hostName}".cron.key must be set in order to use cron service.'';
-          }
-        ]) eachSite
-      );
-
-      services.mysql = lib.mkIf (lib.any (v: v.database.createLocally) (lib.attrValues eachSite)) {
-        enable = true;
-        package = lib.mkDefault pkgs.mariadb;
-        ensureDatabases = lib.mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
-        ensureUsers = lib.mapAttrsToList (hostName: cfg: {
-          name = cfg.database.user;
-          ensurePermissions = {
-            "${cfg.database.name}.*" = "ALL PRIVILEGES";
-          };
-        }) eachSite;
-      };
+        assertions = lib.flatten (
+          lib.mapAttrsToList (hostName: cfg: [
+            {
+              assertion = cfg.database.createLocally -> cfg.database.user == user;
+              message = ''services.invoiceplane.sites."${hostName}".database.user must be ${user} if the database is to be automatically provisioned'';
+            }
+            {
+              assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
+              message = ''services.invoiceplane.sites."${hostName}".database.passwordFile cannot be specified if services.invoiceplane.sites."${hostName}".database.createLocally is set to true.'';
+            }
+            {
+              assertion = cfg.cron.enable -> cfg.cron.key != null;
+              message = ''services.invoiceplane.sites."${hostName}".cron.key must be set in order to use cron service.'';
+            }
+          ]) eachSite
+        );
 
-      services.phpfpm = {
-        phpPackage = pkgs.php81;
-        pools = lib.mapAttrs' (
-          hostName: cfg:
-          (lib.nameValuePair "invoiceplane-${hostName}" {
-            inherit user;
-            group = webserver.group;
-            settings = {
-              "listen.owner" = webserver.user;
-              "listen.group" = webserver.group;
-            } // cfg.poolConfig;
-          })
-        ) eachSite;
-      };
+        services.mysql = lib.mkIf (lib.any (v: v.database.createLocally) (lib.attrValues eachSite)) {
+          enable = true;
+          package = lib.mkDefault pkgs.mariadb;
+          ensureDatabases = lib.mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
+          ensureUsers = lib.mapAttrsToList (hostName: cfg: {
+            name = cfg.database.user;
+            ensurePermissions = {
+              "${cfg.database.name}.*" = "ALL PRIVILEGES";
+            };
+          }) eachSite;
+        };
 
-    }
+        services.phpfpm = {
+          phpPackage = pkgs.php81;
+          pools = lib.mapAttrs' (
+            hostName: cfg:
+            (lib.nameValuePair "invoiceplane-${hostName}" {
+              inherit user;
+              group = webserver.group;
+              settings = {
+                "listen.owner" = webserver.user;
+                "listen.group" = webserver.group;
+              } // cfg.poolConfig;
+            })
+          ) eachSite;
+        };
 
-    {
+      }
 
-      systemd.tmpfiles.rules = lib.flatten (
-        lib.mapAttrsToList (hostName: cfg: [
-          "d ${cfg.stateDir} 0750 ${user} ${webserver.group} - -"
-          "f ${cfg.stateDir}/ipconfig.php 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/logs 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/uploads 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/uploads/archive 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/uploads/customer_files 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/uploads/temp 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/uploads/temp/mpdf 0750 ${user} ${webserver.group} - -"
-          "d ${cfg.stateDir}/tmp 0750 ${user} ${webserver.group} - -"
-        ]) eachSite
-      );
-
-      systemd.services.invoiceplane-config = {
-        serviceConfig.Type = "oneshot";
-        script = lib.concatStrings (
-          lib.mapAttrsToList (hostName: cfg: ''
-            mkdir -p ${cfg.stateDir}/logs \
-                     ${cfg.stateDir}/uploads
-            if ! grep -q IP_URL "${cfg.stateDir}/ipconfig.php"; then
-              cp "${invoiceplane-config hostName cfg}" "${cfg.stateDir}/ipconfig.php"
-            fi
-          '') eachSite
+      {
+
+        systemd.tmpfiles.rules = lib.flatten (
+          lib.mapAttrsToList (hostName: cfg: [
+            "d ${cfg.stateDir} 0750 ${user} ${webserver.group} - -"
+            "f ${cfg.stateDir}/ipconfig.php 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/logs 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/uploads 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/uploads/archive 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/uploads/customer_files 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/uploads/temp 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/uploads/temp/mpdf 0750 ${user} ${webserver.group} - -"
+            "d ${cfg.stateDir}/tmp 0750 ${user} ${webserver.group} - -"
+          ]) eachSite
         );
-        wantedBy = [ "multi-user.target" ];
-      };
 
-      users.users.${user} = {
-        group = webserver.group;
-        isSystemUser = true;
-      };
+        systemd.services.invoiceplane-config = {
+          serviceConfig.Type = "oneshot";
+          script = lib.concatStrings (
+            lib.mapAttrsToList (hostName: cfg: ''
+              mkdir -p ${cfg.stateDir}/logs \
+                       ${cfg.stateDir}/uploads
+              if ! grep -q IP_URL "${cfg.stateDir}/ipconfig.php"; then
+                cp "${invoiceplane-config hostName cfg}" "${cfg.stateDir}/ipconfig.php"
+              fi
+            '') eachSite
+          );
+          wantedBy = [ "multi-user.target" ];
+        };
 
-    }
-    {
+        users.users.${user} = {
+          group = webserver.group;
+          isSystemUser = true;
+        };
 
-      # Cron service implementation
-
-      systemd.timers = lib.mapAttrs' (
-        hostName: cfg:
-        (lib.nameValuePair "invoiceplane-cron-${hostName}" (
-          lib.mkIf cfg.cron.enable {
-            wantedBy = [ "timers.target" ];
-            timerConfig = {
-              OnBootSec = "5m";
-              OnUnitActiveSec = "5m";
-              Unit = "invoiceplane-cron-${hostName}.service";
-            };
-          }
-        ))
-      ) eachSite;
-
-      systemd.services = lib.mapAttrs' (
-        hostName: cfg:
-        (lib.nameValuePair "invoiceplane-cron-${hostName}" (
-          lib.mkIf cfg.cron.enable {
-            serviceConfig = {
-              Type = "oneshot";
-              User = user;
-              ExecStart = "${pkgs.curl}/bin/curl --header 'Host: ${hostName}' http://localhost/invoices/cron/recur/${cfg.cron.key}";
-            };
-          }
-        ))
-      ) eachSite;
+      }
+      {
 
-    }
+        # Cron service implementation
 
-    (lib.mkIf (cfg.webserver == "caddy") {
-      services.caddy = {
-        enable = true;
-        virtualHosts = lib.mapAttrs' (
+        systemd.timers = lib.mapAttrs' (
           hostName: cfg:
-          (lib.nameValuePair "http://${hostName}" {
-            extraConfig = ''
-              root * ${pkg hostName cfg}
-              file_server
-              php_fastcgi unix/${config.services.phpfpm.pools."invoiceplane-${hostName}".socket}
-            '';
-          })
+          (lib.nameValuePair "invoiceplane-cron-${hostName}" (
+            lib.mkIf cfg.cron.enable {
+              wantedBy = [ "timers.target" ];
+              timerConfig = {
+                OnBootSec = "5m";
+                OnUnitActiveSec = "5m";
+                Unit = "invoiceplane-cron-${hostName}.service";
+              };
+            }
+          ))
         ) eachSite;
-      };
-    })
 
-    (lib.mkIf (cfg.webserver == "nginx") {
-      services.nginx = {
-        enable = true;
-        virtualHosts = lib.mapAttrs' (
+        systemd.services = lib.mapAttrs' (
           hostName: cfg:
-          (lib.nameValuePair hostName {
-            root = pkg hostName cfg;
-            extraConfig = ''
-              index index.php index.html index.htm;
-
-              if (!-e $request_filename){
-                rewrite ^(.*)$ /index.php break;
-              }
-            '';
+          (lib.nameValuePair "invoiceplane-cron-${hostName}" (
+            lib.mkIf cfg.cron.enable {
+              serviceConfig = {
+                Type = "oneshot";
+                User = user;
+                ExecStart = "${pkgs.curl}/bin/curl --header 'Host: ${hostName}' http://localhost/invoices/cron/recur/${cfg.cron.key}";
+              };
+            }
+          ))
+        ) eachSite;
+
+      }
 
-            locations = {
-              "/setup".extraConfig = ''
-                rewrite ^(.*)$ http://${hostName}/ redirect;
+      (lib.mkIf (cfg.webserver == "caddy") {
+        services.caddy = {
+          enable = true;
+          virtualHosts = lib.mapAttrs' (
+            hostName: cfg:
+            (lib.nameValuePair "http://${hostName}" {
+              extraConfig = ''
+                root * ${pkg hostName cfg}
+                file_server
+                php_fastcgi unix/${config.services.phpfpm.pools."invoiceplane-${hostName}".socket}
+              '';
+            })
+          ) eachSite;
+        };
+      })
+
+      (lib.mkIf (cfg.webserver == "nginx") {
+        services.nginx = {
+          enable = true;
+          virtualHosts = lib.mapAttrs' (
+            hostName: cfg:
+            (lib.nameValuePair hostName {
+              root = pkg hostName cfg;
+              extraConfig = ''
+                index index.php index.html index.htm;
+
+                if (!-e $request_filename){
+                  rewrite ^(.*)$ /index.php break;
+                }
               '';
 
-              "~ .php$" = {
-                extraConfig = ''
-                  fastcgi_split_path_info ^(.+\.php)(/.+)$;
-                  fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
-                  fastcgi_pass unix:${config.services.phpfpm.pools."invoiceplane-${hostName}".socket};
-                  include ${config.services.nginx.package}/conf/fastcgi_params;
-                  include ${config.services.nginx.package}/conf/fastcgi.conf;
+              locations = {
+                "/setup".extraConfig = ''
+                  rewrite ^(.*)$ http://${hostName}/ redirect;
                 '';
+
+                "~ .php$" = {
+                  extraConfig = ''
+                    fastcgi_split_path_info ^(.+\.php)(/.+)$;
+                    fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
+                    fastcgi_pass unix:${config.services.phpfpm.pools."invoiceplane-${hostName}".socket};
+                    include ${config.services.nginx.package}/conf/fastcgi_params;
+                    include ${config.services.nginx.package}/conf/fastcgi.conf;
+                  '';
+                };
               };
-            };
-          })
-        ) eachSite;
-      };
-    })
+            })
+          ) eachSite;
+        };
+      })
 
-  ]);
+    ]
+  );
 }

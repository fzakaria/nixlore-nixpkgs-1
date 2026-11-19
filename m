From: "0x57e11a" <stella@lifeless.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] docs/stalwart: document stalwart and stalwart.provision
Date: Thu, 19 Nov 2026 12:04:39 +0000
Message-ID: <590402.patch.715e63efaf23@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/715e63efaf235a4c5ad90459cb2ae39ea439ba7a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  33 +++
 .../services/mail/stalwart/default.nix        |   1 +
 .../services/mail/stalwart/provision.nix      |   1 +
 .../services/mail/stalwart/stalwart.md        | 252 ++++++++++++++++++
 4 files changed, 287 insertions(+)
 create mode 100644 nixos/modules/services/mail/stalwart/stalwart.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..28cc497c1807 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -215,6 +215,39 @@
   "module-services-rnsd-quickstart": [
     "index.html#module-services-rnsd-quickstart"
   ],
+  "module-services-stalwart": [
+    "index.html#module-services-stalwart"
+  ],
+  "module-services-stalwart-databases": [
+    "index.html#module-services-stalwart-databases"
+  ],
+  "module-services-stalwart-provision": [
+    "index.html#module-services-stalwart-provision"
+  ],
+  "module-services-stalwart-bootstrap": [
+    "index.html#module-services-stalwart-bootstrap"
+  ],
+  "module-services-stalwart-enterprise": [
+    "index.html#module-services-stalwart-enterprise"
+  ],
+  "module-services-stalwart-proxying": [
+    "index.html#module-services-stalwart-proxying"
+  ],
+  "module-services-stalwart-recovery": [
+    "index.html#module-services-stalwart-recovery"
+  ],
+  "module-services-stalwart-upgrading": [
+    "index.html#module-services-stalwart-upgrading"
+  ],
+  "module-services-stalwart-upgrading-1.0": [
+    "index.html#module-services-stalwart-upgrading-1.0"
+  ],
+  "module-services-stalwart-upgrading-0.16": [
+    "index.html#module-services-stalwart-upgrading-0.16"
+  ],
+  "module-services-stalwart-usage": [
+    "index.html#module-services-stalwart-usage"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
index 0cc7bc2adbf8..359d824c53d7 100644
--- a/nixos/modules/services/mail/stalwart/default.nix
+++ b/nixos/modules/services/mail/stalwart/default.nix
@@ -444,5 +444,6 @@ in
       norpol
       hexstella
     ];
+    doc = ./stalwart.md;
   };
 }
diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
index 3f97b6db2ee1..d7d0dba1dcbc 100644
--- a/nixos/modules/services/mail/stalwart/provision.nix
+++ b/nixos/modules/services/mail/stalwart/provision.nix
@@ -222,5 +222,6 @@ in
     maintainers = with lib.maintainers; [
       hexstella
     ];
+    # meta.doc omitted, shares the main stalwart module documentation
   };
 }
diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
new file mode 100644
index 000000000000..47eeab3a65bd
--- /dev/null
+++ b/nixos/modules/services/mail/stalwart/stalwart.md
@@ -0,0 +1,252 @@
+# Stalwart {#module-services-stalwart}
+
+*Source:* {file}`modules/services/stalwart/default.nix`
+
+*Upstream documentation:* <https://stalw.art/docs>
+
+Stalwart is an open-source mail and collaboration server designed for the modern internet.
+
+## Running Stalwart {#module-services-stalwart-usage}
+
+To enable Stalwart, add the following to your {file}`configuration.nix`:
+```nix
+{
+  services.stalwart = {
+    enable = true;
+    package = pkgs.stalwart_0_16;
+    url = "https://mail.example.com/";
+    admin = {
+      enable = true;
+      username = "admin";
+    };
+    credentials = {
+      admin = "/run/credstore/stalwart-fallback-admin-password";
+    };
+    stateVersion = "26.11";
+  };
+}
+```
+
+Visit the public URL to sign in as the admin account and begin configuring your Stalwart instance.
+
+### Databases {#module-services-stalwart-databases}
+
+Other databases can be configured:
+```nix
+{
+  services.stalwart.settings = {
+    "@type" = "PostgreSql";
+    host = "/var/run/postgresql";
+    database = "stalwart";
+    authUsername = "stalwart";
+    authSecret."@type" = "None";
+  };
+  services.postgresql = {
+    enable = true;
+    ensureDatabase = [ "stalwart" ];
+    ensureUsers = [
+      {
+        name = "stalwart";
+        ensureDBOwnership = true;
+      }
+    ];
+  };
+}
+```
+
+For RocksDB, SQLite, FoundationDB, and MySQL, refer to [the `DataStore` object](https://stalw.art/docs/ref/object/data-store/).
+
+## Recovery mode {#module-services-stalwart-recovery}
+
+To enable recovery mode:
+```nix
+{
+  services.stalwart.recovery = {
+    enable = true;
+    port = 8080;
+  };
+}
+```
+Recovery mode disables many checks and features that could cause problems with using Stalwart,
+putting it into a state where you can use the {option}`services.stalwart.admin` account to fix it.
+
+Do not use this in production.
+
+## Bootstrap Mode {#module-services-stalwart-bootstrap}
+
+Due to the mutable nature of the bootstrap mode, this mode isn't supported on NixOS.
+Please follow the instructions above of one of the other available modes to setup & configure Stalwart.
+
+## Declarative configuration {#module-services-stalwart-provision}
+
+Use {option}`services.stalwart.provision` to declaratively configure your Stalwart instance:
+```nix
+{
+  services.stalwart.provision =
+    let
+      variant = type: value: { "@type" = type; } // value;
+    in
+    {
+      enable = true;
+      urls = [ "http://127.0.0.1:8080/" ];
+      singletons = {
+        SystemSettings = {
+          defaultHostname = "example.com";
+          defaultDomainId = "#main-domain";
+        };
+      };
+      objects = {
+        NetworkListener = {
+          reconcile = true;
+          match = [ "name" ];
+          objects = {
+            listener-mgmt = {
+              name = "management";
+              protocol = "http";
+              bind = [ "[::]:8080" ];
+              implicitTls = false;
+            };
+            listener-smtp-relay = {
+              name = "relay";
+              protocol = "smtp";
+              bind = [ "[::]:25" ];
+              implicitTls = false;
+            };
+            listener-smtp-submission = {
+              name = "submission";
+              protocol = "smtp";
+              bind = [ "[::]:465" ];
+              implicitTls = true;
+            };
+            listener-imap = {
+              name = "imap";
+              protocol = "imap";
+              bind = [ "[::]:993" ];
+              implicitTls = true;
+            };
+            listener-pop3 = {
+              name = "pop3";
+              protocol = "pop3";
+              bind = [ "[::]:995" ];
+              implicitTls = true;
+            };
+            listener-sieve = {
+              name = "sieve";
+              protocol = "manageSieve";
+              bind = [ "[::]:4190" ];
+              implicitTls = false;
+            };
+          };
+        };
+        Domain = {
+          reconcile = true;
+          match = [ "name" ];
+          objects = {
+            main-domain = {
+              isEnabled = true;
+              name = "example.com";
+
+              catchAllAddress = "all@example.com";
+              reportAddressUri = "mailto:postmaster";
+              subAddressing = variant "Enabled" { };
+
+              dnsManagement = variant "Manual" { };
+              certificateManagement = variant "Manual" { };
+              dkimManagement = variant "Automatic" (
+                let
+                  days2millis = days: days * 24 * 60 * 60 * 1000;
+                in
+                {
+                  selectorTemplate = "v{version}-{algorithm}-{date-%Y%m%d}";
+                  rotateAfter = days2millis 90;
+                  retireAfter = days2millis 7;
+                  deleteAfter = days2millis 30;
+                }
+              );
+            };
+          };
+        };
+        Account = {
+          reconcile = false;
+          match = [
+            "name"
+            "domainId"
+          ];
+          objects = {
+            user-nixos = variant "User" {
+              name = "nixos";
+              domainId = "#main-domain";
+              memberGroupIds = [ "#group-admin" ];
+            };
+            group-admin = variant "Group" {
+              name = "admin";
+              domainId = "#main-domain";
+              description = "Administrators";
+              roles = variant "Administrator" { };
+              aliases = [
+                {
+                  enabled = true;
+                  name = "postmaster";
+                  domainId = "#main-domain";
+                }
+              ];
+            };
+          };
+        };
+      };
+    };
+  networking.firewall.allowedTCPPorts = [
+    8080
+    25
+    465
+    993
+    995
+    4190
+  ];
+}
+```
+
+Be careful with reconciling, any object not explicitly defined in an object set will be deleted after a reconcile operation.
+Consider {option}`services.stalwart.provision.objects.<name>.scope` if you need to reconcile some objects of a set without affecting others.
+
+A list of every object/singleton and their properties may be found [here](https://stalw.art/docs/ref/).
+
+### Enterprise {#module-services-stalwart-enterprise}
+
+To configure Stalwart with an enterprise license, enable enterprise mode and put your license information in the Enterprise singleton:
+```nix
+{
+  services.stalwart.provision = {
+    enterprise = true;
+    singletons.Enterprise = {
+      licenseKey = {
+        "@type" = "File";
+        filePath = "/path/to/enterprise-api-key";
+      };
+    };
+  };
+}
+```
+
+### Proxying {#module-services-stalwart-proxying}
+
+If Stalwart is running behind a reverse proxy like Nginx or Caddy, ensure that the proxy is configured to set the `X-Forwarded-For` header to the correct value, and configure Stalwart to accept that:
+`services.stalwart.provision.singletons.Http.useXForwarded = true;`
+
+Nginx
+: `services.nginx.recommendedProxySettings = true;`
+
+Caddy
+: Caddy's reverse proxy automatically sets `X-Forwarded-For`
+
+## Upgrading {#module-services-stalwart-upgrading}
+
+Stalwart has undergone some breaking changes between versions:
+
+### 0.16.27 -> 1.0 {#module-services-stalwart-upgrading-1.0}
+
+Stalwart underwent minor breaking changes in version 1.0, use the [the `stalwart-migrate` tool](https://stalw.art/docs/migration/upgrade-0-16/) to upgrade.
+
+### 0.15.x -> 0.16.x {#module-services-stalwart-upgrading-0.16}
+
+Stalwart underwent major breaking changes in version 0.16, please refer to [the upgrade guide](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING/v0_16.md) for more info.

From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stalwart_1: load default web interface and spam filter rules from store
Date: Thu, 19 Nov 2026 12:04:41 +0000
Message-ID: <590402.patch.f03c3274eed4@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/f03c3274eed47ace4417b53d680ef3e7376b6eae
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `services.stalwart.provision`, default to using the statically built
web UI and spam filter rules, rather than
downloading them from GitHub at run-time.

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/doc/manual/redirects.json               |  3 ++
 .../mail/stalwart/provision-check-sort.lua    | 29 ++++++++++++++
 .../services/mail/stalwart/provision.nix      | 18 ++++++++-
 .../services/mail/stalwart/stalwart.md        | 39 +++++++++++++++++++
 nixos/tests/stalwart/0.16/stalwart.nix        | 25 ++++++++++++
 nixos/tests/stalwart/1.0/stalwart.nix         | 25 ++++++++++++
 nixos/tests/stalwart/spam-filter.nix          | 30 ++++++++++++++
 nixos/tests/stalwart/webui.nix                | 31 +++++++++++++++
 8 files changed, 199 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/stalwart/spam-filter.nix
 create mode 100644 nixos/tests/stalwart/webui.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 28cc497c1807..0dfe43328948 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -218,6 +218,9 @@
   "module-services-stalwart": [
     "index.html#module-services-stalwart"
   ],
+  "module-services-stalwart-bundled-files": [
+    "index.html#module-services-stalwart-bundled-files"
+  ],
   "module-services-stalwart-databases": [
     "index.html#module-services-stalwart-databases"
   ],
diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
index b30960bbd033..a6f18bec52a3 100644
--- a/nixos/modules/services/mail/stalwart/provision-check-sort.lua
+++ b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
@@ -369,6 +369,35 @@ if should_reload then
 			},
 		},
 	})
+
+	-- pack changed applications
+	if instances.Application then
+		table.insert(result, {
+			["@type"] = "create",
+			object = "Action",
+			value = {
+				updateApps = {
+					["@type"] = "UpdateApps",
+				},
+			},
+		})
+	end
+
+	-- after the reload, load spam filter rules from the configured URL
+	local spam_settings = instances.SpamSettings and instances.SpamSettings[1].value
+	if spam_settings and type(spam_settings.spamFilterRulesUrl) == "string" then
+		table.insert(result, {
+			["@type"] = "create",
+			object = "Task",
+			value = {
+				updateSpamRules = {
+					["@type"] = "SpamFilterMaintenance",
+					maintenanceType = "updateRules",
+				},
+			},
+		})
+	end
+
 	print("plan will reload stalwart")
 else print("plan will not reload stalwart") end
 
diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
index d7d0dba1dcbc..1e23523695b9 100644
--- a/nixos/modules/services/mail/stalwart/provision.nix
+++ b/nixos/modules/services/mail/stalwart/provision.nix
@@ -184,7 +184,23 @@ in
         }
       ];
 
-      services.stalwart.provision.result = sorted;
+      services.stalwart.provision = {
+        result = sorted;
+
+        # use the statically packaged web interface and spam filter rules
+        singletons.SpamSettings.spamFilterRulesUrl = lib.mkDefault "file://${stalwart.package.spam-filter}/spam-filter-rules.json.gz";
+        objects.Application = {
+          match = lib.mkDefault [ "description" ];
+          objects.webui = {
+            description = lib.mkDefault "Stalwart Web Interface";
+            resourceUrl = lib.mkDefault "file://${stalwart.package.webui}/webui.zip";
+            urlPrefix = lib.mkDefault [
+              "/admin"
+              "/account"
+            ];
+          };
+        };
+      };
 
       systemd.services.stalwart-provision = {
         description = "Stalwart Configuration Provisioning";
diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
index 47eeab3a65bd..99a94bb7d973 100644
--- a/nixos/modules/services/mail/stalwart/stalwart.md
+++ b/nixos/modules/services/mail/stalwart/stalwart.md
@@ -211,6 +211,45 @@ Consider {option}`services.stalwart.provision.objects.<name>.scope` if you need
 
 A list of every object/singleton and their properties may be found [here](https://stalw.art/docs/ref/).
 
+### Web interface and spam filter rules {#module-services-stalwart-bundled-files}
+
+When {option}`services.stalwart.provision` is enabled, Stalwart gets its web interface and its spam filter rules from {option}`services.stalwart.package`.
+Without it, Stalwart uses the URLs in its own settings, which by default download these files from GitHub.
+
+To use the upstream downloads with {option}`services.stalwart.provision`, set the URLs to the defaults of Stalwart:
+
+```nix
+{
+  services.stalwart.provision = {
+    # for Stalwart 0.16, use `v1.0.11` instead of `v2`
+    objects.Application.objects.webui.resourceUrl =
+      "https://github.com/stalwartlabs/webui/releases/download/v2/webui.zip";
+    singletons.SpamSettings.spamFilterRulesUrl = "https://github.com/stalwartlabs/spam-filter/releases/latest/download/spam-filter-rules.json.gz";
+  };
+}
+```
+
+You can also set only one of the two URLs, for example to get the latest spam filter rules but keep the packaged web interface.
+
+Each time the configuration is provisioned, Stalwart gets the files of all enabled web applications and the spam filter rules again, unless {option}`services.stalwart.provision.reloadSettings` is `false`.
+If `spamFilterRulesUrl` is `null`, Stalwart does not get spam filter rules.
+
+An update of the spam filter rules has these effects on your own changes:
+
+- Stalwart keeps the scores of existing spam tags, and keeps disabled rules, DNSBL servers and HTTP lookups disabled.
+- Stalwart replaces all other changes to objects from the rules file, also if you declare these objects in {option}`services.stalwart.provision.objects`.
+- Stalwart adds objects from the rules file again if you deleted them. Disable a rule instead of deleting it.
+- Stalwart does not change objects that are not in the rules file.
+
+Stalwart does not get new rules between two provisioning runs.
+To get them, for example if you use the URL of the latest upstream rules, use `stalwart-cli` as an administrator:
+
+```ShellSession
+$ stalwart-cli --url http://localhost:8080 --user admin create Task/SpamFilterMaintenance --field maintenanceType=updateRules
+```
+
+Stalwart starts before its configuration is provisioned, so on the first start it tries to download the upstream files from GitHub, also if the URLs are set to the packaged files.
+
 ### Enterprise {#module-services-stalwart-enterprise}
 
 To configure Stalwart with an enterprise license, enable enterprise mode and put your license information in the Enterprise singleton:
diff --git a/nixos/tests/stalwart/0.16/stalwart.nix b/nixos/tests/stalwart/0.16/stalwart.nix
index d7d8106b10e5..0de08042b463 100644
--- a/nixos/tests/stalwart/0.16/stalwart.nix
+++ b/nixos/tests/stalwart/0.16/stalwart.nix
@@ -15,6 +15,8 @@ in
     {
       imports = [
         ./stalwart-config.nix
+        ../spam-filter.nix
+        ../webui.nix
       ];
 
       environment.systemPackages = [
@@ -72,6 +74,18 @@ in
 
       machine.succeed("test-smtp-submission")
 
+      with subtest("packaged web interface"):
+        for path in ["admin", "account"]:
+          machine.wait_until_succeeds(f"curl --fail --silent --location http://localhost:8080/{path}/ | grep '<title>Portal</title>'", timeout=60)
+
+      stalwart_cli = "STALWART_URL=http://localhost:8080 STALWART_USER=fallback_admin STALWART_PASSWORD=hunter2 stalwart-cli"
+
+      def wait_for_rule_priority(priority):
+        machine.wait_until_succeeds(f"{stalwart_cli} query SpamRule --json | jq --slurp --exit-status 'flatten | any(.name == \"STWT_SHORT_BAD_HEADERS\" and .priority == {priority})'", timeout=300)
+
+      with subtest("packaged spam filter rules"):
+        wait_for_rule_priority(1000)
+
       # restart stalwart to test rocksdb compaction of existing database
       machine.succeed("systemctl restart stalwart.service")
       wait_for_ports()
@@ -79,6 +93,17 @@ in
       machine.succeed("test-imap-read")
 
       machine.succeed("curl --fail http://localhost:8080")
+
+      with subtest("changed web interface"):
+        machine.succeed("/run/current-system/specialisation/changed-webui/bin/switch-to-configuration test")
+        machine.wait_until_succeeds("curl --fail --silent --location http://localhost:8080/admin/ | grep '<title>Changed</title>'", timeout=60)
+
+      with subtest("changed spam filter rules"):
+        tag = machine.succeed(f"{stalwart_cli} query SpamTag --json | jq --slurp --raw-output 'flatten | map(select(.tag == \"ABUSE_FROM_INJECTOR\"))[0].id'").strip()
+        machine.succeed(f"{stalwart_cli} update SpamTag {tag} --field score=7.5")
+        machine.succeed("/run/booted-system/specialisation/changed-spam-filter/bin/switch-to-configuration test")
+        wait_for_rule_priority(1234)
+        machine.succeed(f"{stalwart_cli} get SpamTag {tag} --json | jq --exit-status '.score == 7.5'")
     '';
 
   meta = {
diff --git a/nixos/tests/stalwart/1.0/stalwart.nix b/nixos/tests/stalwart/1.0/stalwart.nix
index 760b9f52b0af..a2506960c381 100644
--- a/nixos/tests/stalwart/1.0/stalwart.nix
+++ b/nixos/tests/stalwart/1.0/stalwart.nix
@@ -15,6 +15,8 @@ in
     {
       imports = [
         ./stalwart-config.nix
+        ../spam-filter.nix
+        ../webui.nix
       ];
 
       environment.systemPackages = [
@@ -72,6 +74,18 @@ in
 
       machine.succeed("test-smtp-submission")
 
+      with subtest("packaged web interface"):
+        for path in ["admin", "account"]:
+          machine.wait_until_succeeds(f"curl --fail --silent --location http://localhost:8080/{path}/ | grep '<title>Portal</title>'", timeout=60)
+
+      stalwart_cli = "STALWART_URL=http://localhost:8080 STALWART_USER=fallback_admin STALWART_PASSWORD=hunter2 stalwart-cli"
+
+      def wait_for_rule_priority(priority):
+        machine.wait_until_succeeds(f"{stalwart_cli} query SpamRule --json | jq --slurp --exit-status 'flatten | any(.name == \"STWT_SHORT_BAD_HEADERS\" and .priority == {priority})'", timeout=300)
+
+      with subtest("packaged spam filter rules"):
+        wait_for_rule_priority(1000)
+
       # restart stalwart to test rocksdb compaction of existing database
       machine.succeed("systemctl restart stalwart.service")
       wait_for_ports()
@@ -79,6 +93,17 @@ in
       machine.succeed("test-imap-read")
 
       machine.succeed("curl --fail http://localhost:8080")
+
+      with subtest("changed web interface"):
+        machine.succeed("/run/current-system/specialisation/changed-webui/bin/switch-to-configuration test")
+        machine.wait_until_succeeds("curl --fail --silent --location http://localhost:8080/admin/ | grep '<title>Changed</title>'", timeout=60)
+
+      with subtest("changed spam filter rules"):
+        tag = machine.succeed(f"{stalwart_cli} query SpamTag --json | jq --slurp --raw-output 'flatten | map(select(.tag == \"ABUSE_FROM_INJECTOR\"))[0].id'").strip()
+        machine.succeed(f"{stalwart_cli} update SpamTag {tag} --field score=7.5")
+        machine.succeed("/run/booted-system/specialisation/changed-spam-filter/bin/switch-to-configuration test")
+        wait_for_rule_priority(1234)
+        machine.succeed(f"{stalwart_cli} get SpamTag {tag} --json | jq --exit-status '.score == 7.5'")
     '';
 
   meta = {
diff --git a/nixos/tests/stalwart/spam-filter.nix b/nixos/tests/stalwart/spam-filter.nix
new file mode 100644
index 000000000000..298efbbf501e
--- /dev/null
+++ b/nixos/tests/stalwart/spam-filter.nix
@@ -0,0 +1,30 @@
+# change the priority of a packaged spam filter rule
+{ config, pkgs, ... }:
+
+let
+  stalwart = config.services.stalwart;
+in
+{
+  environment.systemPackages = [
+    pkgs.jq
+    stalwart.provision.package
+  ];
+
+  specialisation.changed-spam-filter.configuration = {
+    services.stalwart.provision.singletons.SpamSettings.spamFilterRulesUrl =
+      let
+        changed =
+          pkgs.runCommand "changed-spam-filter"
+            {
+              nativeBuildInputs = [ pkgs.jq ];
+            }
+            ''
+              mkdir $out
+              zcat ${stalwart.package.spam-filter}/spam-filter-rules.json.gz \
+                | jq '(.SpamRule[] | select(.name == "STWT_SHORT_BAD_HEADERS") | .priority) = 1234' \
+                | gzip -n > $out/spam-filter-rules.json.gz
+            '';
+      in
+      "file://${changed}/spam-filter-rules.json.gz";
+  };
+}
diff --git a/nixos/tests/stalwart/webui.nix b/nixos/tests/stalwart/webui.nix
new file mode 100644
index 000000000000..b109d02dfc68
--- /dev/null
+++ b/nixos/tests/stalwart/webui.nix
@@ -0,0 +1,31 @@
+# superficially change the packaged web UI
+{ config, pkgs, ... }:
+
+let
+  stalwart = config.services.stalwart;
+in
+{
+  environment.systemPackages = [ stalwart.provision.package ];
+
+  specialisation.changed-webui.configuration = {
+    services.stalwart.provision.objects.Application.objects.webui.resourceUrl =
+      let
+        changed =
+          pkgs.runCommand "changed-webui"
+            {
+              nativeBuildInputs = [
+                pkgs.unzip
+                pkgs.zip
+              ];
+            }
+            ''
+              mkdir $out
+              unzip -q ${stalwart.package.webui}/webui.zip -d webui
+              cd webui
+              substituteInPlace index.html --replace-fail "<title>Portal</title>" "<title>Changed</title>"
+              zip -qr $out/webui.zip .
+            '';
+      in
+      "file://${changed}/webui.zip";
+  };
+}

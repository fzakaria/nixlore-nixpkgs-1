From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: document nextcloud-occ command
Date: Sat, 05 Jul 2025 16:46:25 +0000
Message-ID: <422741.patch.f147221e211a@nixpkgs.nixlore.dev>
In-Reply-To: <422741@nixpkgs.nixlore.dev>
References: <422741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422741/commits/f147221e211a47a2c8e4b949bc1431508712a603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear how to use this command in other systemd units, this
section gives a recommendation.

I realized that there's no explicit mention of `nextcloud-occ` in the
first place, so I wrote some introductory sentences as well.

(cherry picked from commit 5a6f0a43ae1d7c4a8ec71e749cf623076c9dcfa1)
---
 nixos/doc/manual/redirects.json              |  3 ++
 nixos/modules/services/web-apps/nextcloud.md | 31 ++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 94b010392ea3..aec2e4181092 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -578,6 +578,9 @@
   "module-services-nextcloud-httpd": [
     "index.html#module-services-nextcloud-httpd"
   ],
+  "module-services-nextcloud-occ": [
+    "index.html#module-services-nextcloud-occ"
+  ],
   "installing-apps-php-extensions-nextcloud": [
     "index.html#installing-apps-php-extensions-nextcloud"
   ],
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 700cee34f4f8..18ee61b43583 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -56,6 +56,37 @@ it's needed to add them to
 Auto updates for Nextcloud apps can be enabled using
 [`services.nextcloud.autoUpdateApps`](#opt-services.nextcloud.autoUpdateApps.enable).
 
+## `nextcloud-occ` {#module-services-nextcloud-occ}
+
+The management command [`occ`](https://docs.nextcloud.com/server/stable/admin_manual/occ_command.html) can be
+invoked by using the `nextcloud-occ` wrapper that's globally available on a system with Nextcloud enabled.
+
+It requires elevated permissions to become the `nextcloud` user. Given the way the privilege
+escalation is implemented, parameters passed via the environment to Nextcloud (e.g. `OC_PASS`) are
+currently ignored.
+
+Custom service units that need to run `nextcloud-occ` either need elevated privileges
+or the systemd configuration from `nextcloud-setup.service` (recommended):
+
+```nix
+{ config, ... }: {
+  systemd.services.my-custom-service = {
+    script = ''
+      nextcloud-occ …
+    '';
+    serviceConfig = {
+      inherit (config.systemd.services.nextcloud-cron.serviceConfig)
+        User
+        LoadCredential
+        KillMode;
+    };
+  };
+}
+```
+
+Please note that the options required are subject to change. Please make sure to read the
+release notes when upgrading.
+
 ## Common problems {#module-services-nextcloud-pitfalls-during-upgrade}
 
   - **General notes.**

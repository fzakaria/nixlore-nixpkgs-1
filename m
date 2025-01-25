From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: expose finalPackage
Date: Sat, 25 Jan 2025 22:40:34 +0000
Message-ID: <376818.patch.8688bb5ab042@nixpkgs.nixlore.dev>
In-Reply-To: <376818@nixpkgs.nixlore.dev>
References: <376818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376818/commits/8688bb5ab0424598269438c667d1a93e21cc09dc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index aa9f074a6178..7e884357cbc8 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -305,6 +305,15 @@ in {
       example = "php82";
     };
 
+    finalPackage = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        Package to the finalized Nextcloud package, including all installed apps.
+        This is automatically set by the module.
+      '';
+    };
+
     maxUploadSize = mkOption {
       default = "512M";
       type = types.str;
@@ -925,6 +934,8 @@ in {
         "L+ ${datadir}/config/override.config.php - - - - ${overrideConfig}"
       ];
 
+      services.nextcloud.finalPackage = webroot;
+
       systemd.services = {
         # When upgrading the Nextcloud package, Nextcloud can report errors such as
         # "The files of the app [all apps in /var/lib/nextcloud/apps] were not replaced correctly"

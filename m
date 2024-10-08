From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redmine: Allow importing repositories at startup
Date: Tue, 08 Oct 2024 15:26:53 +0000
Message-ID: <347302.patch.ca013d96cb67@nixpkgs.nixlore.dev>
In-Reply-To: <347302@nixpkgs.nixlore.dev>
References: <347302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347302/commits/ca013d96cb6756775d9b93fa37ceb4a4800966da
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the size of the repository, the import process might take
some time or might even timeout if it's done over the webserver. By
enabling this option, the timeout of the systemd unit is disabled in
order to not interrupt the import process and thus it's recommended to
enable this option only for the initial import and to disable it
afterwards.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 549228a4dae4..b766694b6d3d 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -92,6 +92,19 @@ in
         description = "The state directory, logs and plugins are stored here.";
       };
 
+      importRepositories = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Import repositories into Redmine database at startup. Depending on the
+          size of the repository, the import process might take some time or might
+          even timeout if it's done over the webserver. By enabling this option,
+          the timeout of the systemd unit is disabled in order to not interrupt
+          the import process and thus it's recommended to enable this option only
+          for the initial import and to disable it afterwards.
+        '';
+      };
+
       settings = mkOption {
         type = format.type;
         default = {};
@@ -427,13 +440,17 @@ in
         ${bundle} exec rake db:migrate
         ${bundle} exec rake redmine:plugins:migrate
         ${bundle} exec rake redmine:load_default_data
+
+        ${optionalString cfg.importRepositories ''
+          ${bundle} exec rails runner "Repository.fetch_changesets"
+        ''}
       '';
 
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        TimeoutSec = "300";
+        TimeoutSec = if cfg.importRepositories then "infinity" else "300";
         WorkingDirectory = "${cfg.package}/share/redmine";
         ExecStart="${bundle} exec rails server -u webrick -e production -b ${toString cfg.address} -p ${toString cfg.port} -P '${cfg.stateDir}/redmine.pid'";
       };

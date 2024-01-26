From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: sidekiq-cluster and queue grouping
Date: Fri, 26 Jan 2024 13:17:39 +0000
Message-ID: <284019.patch.675c080d177b@nixpkgs.nixlore.dev>
In-Reply-To: <284019@nixpkgs.nixlore.dev>
References: <284019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284019/commits/675c080d177b621d7425ddfddf526ae4b6ea8cdb
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 75 +++++++++++++++++++++++++-
 nixos/tests/gitlab.nix                 | 13 ++++-
 2 files changed, 85 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 6756d59cf367..aaea6145c502 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -944,6 +944,19 @@ in {
         '';
       };
 
+      sidekiq.queueGroups = mkOption {
+        type = types.attrsOf (types.listOf types.str);
+        default = {};
+        apply = x: builtins.mapAttrs (_: v: lib.concatStringsSep "," v) x;
+        description = ''
+          TODO
+          Every named queue or queue namespace is removed from the default sidekiq-cluster instance.
+          Use this options to have dedicated sidekiq process for some queues.
+
+          mailers and default queue is always added on all processes. This is a GitLab imposed restriction.
+        '';
+      };
+
       logrotate = {
         enable = mkOption {
           type = types.bool;
@@ -1413,7 +1426,61 @@ in {
       };
     };
 
-    systemd.services.gitlab-sidekiq = {
+    systemd.services.gitlab-sidekiq-cluster = {
+      after = [
+        "network.target"
+        "redis-gitlab.service"
+        "postgresql.service"
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ];
+      bindsTo = [
+        "redis-gitlab.service"
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ] ++ optional (cfg.databaseHost == "") "postgresql.service";
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      environment = gitlabEnv // (optionalAttrs cfg.sidekiq.memoryKiller.enable {
+        SIDEKIQ_MEMORY_KILLER_MAX_RSS = cfg.sidekiq.memoryKiller.maxMemory;
+        SIDEKIQ_MEMORY_KILLER_GRACE_TIME = cfg.sidekiq.memoryKiller.graceTime;
+        SIDEKIQ_MEMORY_KILLER_SHUTDOWN_WAIT = cfg.sidekiq.memoryKiller.shutdownWait;
+      });
+      path = with pkgs; [
+        postgresqlPackage
+        git
+        ruby
+        openssh
+        nodejs
+        gnupg
+
+        # Needed for GitLab project imports
+        gnutar
+        gzip
+
+        procps # Sidekiq MemoryKiller
+      ];
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "always";
+        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
+        ExecStart=
+        let
+          queueGroups = if cfg.sidekiq.queueGroups == {} then
+            # when no custom queue groups are specified we need to add all queues, as `--negate` without
+            # any specified queue groups results in an sidekiq-cluster refusing to start.
+            "\"*\""
+          else
+            "--negate ${lib.concatStringsSep " " (builtins.attrValues cfg.sidekiq.queueGroups)}";
+        in
+        "${cfg.packages.gitlab}/share/gitlab/bin/sidekiq-cluster -e production -r ${cfg.packages.gitlab}/share/gitlab ${queueGroups}";
+      };
+    };
+
+    systemd.services.gitlab-sidekiq-cluster-filtered = lib.mkIf (cfg.sidekiq.queueGroups != {}) {
       after = [
         "network.target"
         "redis-gitlab.service"
@@ -1454,7 +1521,11 @@ in {
         TimeoutSec = "infinity";
         Restart = "always";
         WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        ExecStart="${cfg.packages.gitlab.rubyEnv}/bin/sidekiq -C \"${cfg.packages.gitlab}/share/gitlab/config/sidekiq_queues.yml\" -e production";
+        ExecStart=
+        let
+          queueGroups = "${lib.concatStringsSep " " (builtins.attrValues cfg.sidekiq.queueGroups)}";
+        in
+        "${cfg.packages.gitlab}/share/gitlab/bin/sidekiq-cluster -e production -r ${cfg.packages.gitlab}/share/gitlab ${queueGroups}";
       };
     };
 
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 8d3126425311..6f7aca0ab5c2 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -89,6 +89,9 @@ in {
           dbFile = pkgs.writeText "dbsecret" "we2quaeZ";
           jwsFile = pkgs.runCommand "oidcKeyBase" {} "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
         };
+        sidekiq.queueGroups = {
+          cronjob = [ "cronjob" ];
+        };
       };
     };
   };
@@ -172,7 +175,8 @@ in {
         gitlab.wait_for_unit("gitlab-mailroom.service")
         gitlab.wait_for_unit("gitlab.service")
         gitlab.wait_for_unit("gitlab-pages.service")
-        gitlab.wait_for_unit("gitlab-sidekiq.service")
+        gitlab.wait_for_unit("gitlab-sidekiq-cluster.service")
+        gitlab.wait_for_unit("gitlab-sidekiq-cluster-filtered.service")
         gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/tmp/sockets/gitlab.socket")
         gitlab.wait_until_succeeds("curl -sSf http://gitlab/users/sign_in")
       '';
@@ -180,6 +184,13 @@ in {
       # The actual test of GitLab. Only push data to GitLab if
       # `doSetup` is is true.
       test = doSetup: ''
+        gitlab.fail(
+            "journalctl -u gitlab-sidekiq-cluster.service | grep 'Listening on queues' | grep cronjob"
+        )
+        gitlab.succeed(
+            "journalctl -u gitlab-sidekiq-cluster-filtered.service | grep 'Listening on queues' | grep cronjob"
+        )
+
         GIT_SSH_COMMAND = "ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null"
 
         gitlab.succeed(

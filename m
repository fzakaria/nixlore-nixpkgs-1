From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/slurm: sync with upstream .service files
Date: Thu, 16 Nov 2023 18:28:21 +0000
Message-ID: <267936.patch.217ce7b59a56@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/217ce7b59a5693c374916c96ffb145d0133d58e1
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For instance, switch from "forking" to "simple", use RuntimeDirectory instead of /var/spool,
wait for network-online instead of network.target
---
 .../services/computing/slurm/slurm.nix        | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 179628a14a11..f4a7c2c60fad 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -371,13 +371,21 @@ in
       wants = [ "network-online.target" ];
 
       serviceConfig = {
-        Type = "forking";
-        KillMode = "process";
-        ExecStart = "${wrappedSlurm}/bin/slurmd";
-        PIDFile = "/run/slurmd.pid";
+        Delegate="Yes";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        # The 23.02.06.01 release assumes slurm*d run as Type = "simple",
+        # with the `-D` flag ensuring the daemons stay in foreground.
+        # Already in 23.11.0.0-rc1 the template .service files
+        # suggest to use Type = "notify", and introduce the `--systemd`
+        # flag instead of `-D`. We'll want to update this line with the release:
+        ExecStart = "${wrappedSlurm}/bin/slurmd -D";
+        KillMode = "process";
         LimitMEMLOCK = "infinity";
-        Delegate="Yes";
+        LimitNOFILE = 131072;
+        LimitSTACK = "infinity";
+        RuntimeDirectoryMode = "0755";
+        RuntimeDirectory = "slurm";
+        Type = "simple";
       };
     };
 
@@ -392,14 +400,14 @@ in
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "munged.service" ];
+      after = [ "network-online.target" "munged.service" ];
       requires = [ "munged.service" ];
 
       serviceConfig = {
-        Type = "forking";
-        ExecStart = "${wrappedSlurm}/bin/slurmctld";
-        PIDFile = "/run/slurmctld.pid";
+        Type = "simple";
+        ExecStart = "${wrappedSlurm}/bin/slurmctld -D";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        LimitNOFILE = 65536;
       };
     };
 
@@ -410,7 +418,11 @@ in
       path = with pkgs; [ wrappedSlurm munge coreutils ];
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "munged.service" "mysql.service" ];
+      after = [
+        "network-online.target"
+        "munged.service"
+        "mysql.service"
+      ];
       requires = [ "munged.service" "mysql.service" ];
 
       preStart = ''
@@ -429,8 +441,8 @@ in
       serviceConfig = {
         RuntimeDirectory = "slurmdbd";
         Type = "simple";
-        PIDFile = "/run/slurmdbd.pid";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        LimitNOFILE = 65536;
       };
     };
 

From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/autossh: assign monitoringPort with environment variable
Date: Thu, 19 Jun 2025 18:36:20 +0000
Message-ID: <418228.patch.f974c2cc9679@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/f974c2cc9679db9206d3c0ff4c35a08872941be1
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -M flag is now used by SSH's "master mode". AutoSSH included the
AUTOSSH_PORT environment variable to allow this mode to be used.
---
 nixos/modules/services/networking/autossh.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 83d0c13772d2..5efc9f756756 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -95,18 +95,23 @@ in
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
 
-          # To be able to start the service with no network connection
-          environment.AUTOSSH_GATETIME = "0";
+          environment = {
+            # To be able to start the service with no network connection
+            AUTOSSH_GATETIME = "0";
 
-          # How often AutoSSH checks the network, in seconds
-          environment.AUTOSSH_POLL = "30";
+            # How often AutoSSH checks the network, in seconds
+            AUTOSSH_POLL = "30";
+
+            # We use the variable instead of the flag to allow `ssh -M` "master mode" to be used
+            AUTOSSH_PORT = toString value.monitoringPort;
+          };
 
           serviceConfig = {
             User = "${value.user}";
             # AutoSSH may exit with 0 code if the SSH session was
             # gracefully terminated by either local or remote side.
             Restart = "on-success";
-            ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString value.monitoringPort} ${lib.strings.concatStringsSep " " value.sshArgs} ${value.destination}";
+            ExecStart = "${pkgs.autossh}/bin/autossh ${lib.strings.concatStringsSep " " value.sshArgs} ${value.destination}";
           };
         })
       ) cfg.sessions;

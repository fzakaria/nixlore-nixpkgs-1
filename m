From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/autossh: split extraArguments into sshArgs and destination
Date: Thu, 19 Jun 2025 18:36:18 +0000
Message-ID: <418228.patch.d63df8cbeb5f@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/d63df8cbeb5fd39bd799159fb644f314cee2c9dc
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it more clear what the options do, and allows the SSH flags
to be a list instead of one long string.
---
 .../manual/release-notes/rl-2511.section.md   |  3 ++
 nixos/modules/services/networking/autossh.nix | 30 ++++++++++++-------
 2 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 4d5aaad35eea..40528bc0ca92 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -51,6 +51,9 @@
 - The AutoSSH module has been updated and requires configuration changes:
   - `services.autossh.sessions` now uses named attributes instead of a list, removing the need for sessions to have a `name`.
     - `services.autossh.sessions = [ { name = "some-name"; user = "some-user"; } ];` would be `services.autossh.sessions.some-name = { user = "some-user"; };`.
+  - `extraArguments` has been removed in favor of `sshArgs` and `destination`.
+    - `sshArgs` is a list of flags for the underlying SSH command (i.e. `[ "-N" "-D4343" ]`)
+    - `destination` is the user and host to connect to (i.e. `"bill@socks.example.net"`)
 
 - The `yeahwm` package and `services.xserver.windowManager.yeahwm` module were removed due to the package being broken and unmaintained upstream.
 
diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 7aaf26f2f089..ad8c5c6b38a3 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -37,15 +37,21 @@ in
                   style monitoring
                 '';
               };
-              extraArguments = lib.mkOption {
-                type = lib.types.separatedString " ";
-                example = "-N -D4343 bill@socks.example.net";
+              sshArgs = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                example = [
+                  "-N"
+                  "-D4343"
+                ];
                 description = ''
-                  Arguments to be passed to AutoSSH and retransmitted to SSH
-                  process. Some meaningful options include -N (don't run remote
-                  command), -D (open SOCKS proxy on local port), -R (forward
-                  remote port), -L (forward local port), -v (Enable debug). Check
-                  ssh manual for the complete list.
+                  Arguments to be passed to the SSH session, see `man ssh` for possible options.
+                '';
+              };
+              destination = lib.mkOption {
+                type = lib.types.str;
+                example = "bill@socks.example.net";
+                description = ''
+                  The user and host you want AutoSSH to connect to.
                 '';
               };
             };
@@ -62,7 +68,11 @@ in
           socks-peer = {
             user = "bill";
             monitoringPort = 20000;
-            extraArguments = "-N -D4343 billremote@socks.host.net";
+            sshArgs = [
+              "-N"
+              "-D4343"
+            ];
+            destination = "bill@socks.example.net";
           };
         };
 
@@ -96,7 +106,7 @@ in
             # AutoSSH may exit with 0 code if the SSH session was
             # gracefully terminated by either local or remote side.
             Restart = "on-success";
-            ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString value.monitoringPort} ${value.extraArguments}";
+            ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString value.monitoringPort} ${lib.strings.concatStringsSep " " value.sshArgs} ${value.destination}";
           };
         })
       ) cfg.sessions;

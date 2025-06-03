From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh-serve: wrapper for SSH ForceCommand
Date: Tue, 03 Jun 2025 15:09:58 +0000
Message-ID: <413627.patch.23e34a0cf976@nixpkgs.nixlore.dev>
In-Reply-To: <413627@nixpkgs.nixlore.dev>
References: <413627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413627/commits/23e34a0cf976ae9e2be58bdbf2d66505cdaef639
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to complications of SSH handling some Nix implementations require a "sanity check" before operating via the ssh protocol.
By providing a wrapper script which enforces one of the corresponding access modes the sanity check can be included.
This wrapper will check a number of factors to determine what commands the client is trying to execute and then compare them with a build-time generated allow-list.

Note that therefore this is distinct from a plain command filter (which would validate the command and pass it on) or some sort of sandbox (which would restrict permissions while presenting a complete environment).
Instead this is a custom non-interactive shell providing only the specified commands to begin with.
As such there is no risk of using escape sequences or special shell characters, and there is no way to run malicious commands such as a fork bomb or similar.

The default configuration should work for both CppNix and Lix.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/modules/services/misc/nix-ssh-serve.nix | 121 +++++++++++++++++-
 1 file changed, 114 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
index 3b09ca0f1be0..cc353269d185 100644
--- a/nixos/modules/services/misc/nix-ssh-serve.nix
+++ b/nixos/modules/services/misc/nix-ssh-serve.nix
@@ -6,11 +6,45 @@
 }:
 let
   cfg = config.nix.sshServe;
-  command =
-    if cfg.protocol == "ssh" then
-      "nix-store --serve ${lib.optionalString cfg.write "--write"}"
-    else
-      "nix-daemon --stdio";
+  template = input: command: ''
+    ${lib.escapeShellArg input})
+    ${lib.escapeShellArgs command}
+    ;;
+  '';
+  buildCommand =
+    commands:
+    pkgs.writeShellApplication {
+      name = "nix-serve-forcecommand";
+      text = ''
+        runCommand() {
+          case "$1" in
+        ${builtins.concatStringsSep "\n" (
+          builtins.map ({ input, command }: template input command) commands
+        )}
+            # some Nix implementations use "exec", emulate this
+            "exec "*)
+              runCommand "''${1##"exec "}"
+              exit
+              ;;
+            # other commands are prohibited
+            *)
+              printf "not running unknown command '%s'\\n" "$1" >&2
+              exit 1
+          esac
+        }
+
+        # Nix implementations may pass a command directly, however some implementations pass "bash" as the command to run interactively
+        if test -n "''${SSH_ORIGINAL_COMMAND:+x}" && test "$SSH_ORIGINAL_COMMAND" != bash; then
+          runCommand "$SSH_ORIGINAL_COMMAND"
+        else
+          while read -r line; do
+            runCommand "$line"
+          done
+        fi
+      '';
+      runtimeInputs = [ config.nix.package ];
+    };
+  command = buildCommand cfg.allowed-commands;
 in
 {
   options = {
@@ -51,8 +85,81 @@ in
         description = "The specific Nix-over-SSH protocol to use.";
       };
 
-    };
+      allowed-commands = lib.mkOption {
+        description = ''
+          List of commands to handle in the SSH *ForceCommand*.
+
+          Since some implementations use multiple commands (such as `echo started` as a ready-check)
+          it is important to be able to handle multiple commands.
+          Additionally those commands may be presented multiple ways (as arguments, on stdin, etc.).
+          This is a complete list of input/command pairs where the verbatim input triggers the
+          corresponding command.
+        '';
+        type = lib.types.listOf (
+          lib.types.submodule {
+            options = {
+              input = lib.mkOption {
+                type = lib.types.str;
+                description = "Raw input string as passed to the *ForceCommand*.";
+                example = "nix-store --serve";
+              };
+              command = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                description = ''
+                  Command as an array of strings to exec.
 
+                  If you need to shell out (e.g. to run multiple commands), use `[ "sh" "-c" "my_code" ]` or similar.
+                '';
+                example = [
+                  "nix-store"
+                  "--serve"
+                ];
+              };
+            };
+          }
+        );
+        defaultText = ''
+          Depending on the chosen protocol and whether write support is enabled, appropriate commands are enabled:
+
+          - `nix-store --serve`
+          - `nix-store --serve --write`
+          - `nix-daemon --stdio`
+        '';
+        default = (
+          [
+            {
+              input = "echo started";
+              command = [
+                "echo"
+                "started"
+              ];
+            }
+          ]
+          ++ lib.optional (cfg.protocol == "ssh") {
+            input = "nix-store --serve";
+            command = [
+              "nix-store"
+              "--serve"
+            ];
+          }
+          ++ lib.optional (cfg.protocol == "ssh" && cfg.write) {
+            input = "nix-store --serve --write";
+            command = [
+              "nix-store"
+              "--serve"
+              "--write"
+            ];
+          }
+          ++ lib.optional (cfg.protocol == "ssh-ng") {
+            input = "nix-daemon --stdio";
+            command = [
+              "nix-daemon"
+              "--stdio"
+            ];
+          }
+        );
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -76,7 +183,7 @@ in
         PermitTTY no
         PermitTunnel no
         X11Forwarding no
-        ForceCommand ${config.nix.package.out}/bin/${command}
+        ForceCommand ${lib.getExe command}
       Match All
     '';
 

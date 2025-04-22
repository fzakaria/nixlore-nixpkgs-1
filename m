From: "Evelyn Alicke" <dev@evl.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: use override priorities to set SSH_AUTH_SOCK
Date: Tue, 22 Apr 2025 16:12:51 +0000
Message-ID: <400878.patch.66c55f9e256b@nixpkgs.nixlore.dev>
In-Reply-To: <400878@nixpkgs.nixlore.dev>
References: <400878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400878/commits/66c55f9e256bbf0bf007a55557a77b529fe45cc3
X-GitHub-Login: evlli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these changes ensure that any conflicting two servies providing an SSH_AUTH_SOCK will conflict by default if they're both enabled, making the user set a higher priority on the service of their choosing or just enable the other service they don't wish to use.

asserts are replaced by addErrorContext, which gives the user some helpful information if they have another agent enabled already
---
 nixos/modules/programs/gnupg.nix                | 17 +++++------------
 nixos/modules/programs/ssh.nix                  | 11 +++++------
 .../modules/services/security/yubikey-agent.nix |  8 +++-----
 3 files changed, 13 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index b8e88aa64023..fb364901df8b 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -226,17 +226,10 @@ in
       Match host * exec "${pkgs.runtimeShell} -c '${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1'"
     '';
 
-    environment.extraInit = mkIf cfg.agent.enableSSHSupport ''
-      if [ -z "$SSH_AUTH_SOCK" ]; then
-        export SSH_AUTH_SOCK=$(${cfg.package}/bin/gpgconf --list-dirs agent-ssh-socket)
-      fi
-    '';
-
-    assertions = [
-      {
-        assertion = cfg.agent.enableSSHSupport -> !config.programs.ssh.startAgent;
-        message = "You can't use ssh-agent and GnuPG agent with SSH support enabled at the same time!";
-      }
-    ];
+    environment.variables.SSH_AUTH_SOCK = lib.mkIf cfg.agent.enableSSHSupport (
+      builtins.addErrorContext "while setting SSH_AUTH_SOCK, did you enable another agent already?" (
+        lib.mkDefault "$(${cfg.package}/bin/gpgconf --list-dirs agent-ssh-socket)"
+      )
+    );
   };
 }
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 443878715bc0..e65536aa6cb0 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -397,12 +397,11 @@ in
       environment.DISPLAY = "fake"; # required to make ssh-agent start $SSH_ASKPASS
     };
 
-    environment.extraInit = lib.optionalString cfg.startAgent ''
-      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
-        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
-      fi
-    '';
-
+    environment.variables.SSH_AUTH_SOCK = lib.mkIf cfg.startAgent (
+      builtins.addErrorContext "while setting SSH_AUTH_SOCK, did you enable another agent already?" (
+        lib.mkDefault "$XDG_RUNTIME_DIR/ssh-agent"
+      )
+    );
     environment.variables.SSH_ASKPASS = lib.optionalString cfg.enableAskPassword cfg.askPassword;
 
   };
diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
index 0cfc34b13553..bea9ac751f62 100644
--- a/nixos/modules/services/security/yubikey-agent.nix
+++ b/nixos/modules/services/security/yubikey-agent.nix
@@ -51,10 +51,8 @@ in
     # Yubikey-agent expects pcsd to be running in order to function.
     services.pcscd.enable = true;
 
-    environment.extraInit = ''
-      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
-        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/yubikey-agent/yubikey-agent.sock"
-      fi
-    '';
+    environment.variables.SSH_AUTH_SOCK = builtins.addErrorContext "while setting SSH_AUTH_SOCK, did you enable another agent already?" (
+      lib.mkDefault "$XDG_RUNTIME_DIR/yubikey-agent/yubikey-agent.sock"
+    );
   };
 }

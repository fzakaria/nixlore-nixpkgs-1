From: "mood" <74420740+no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] added a new option to set SSH_AUTH_SOCK
Date: Sun, 12 May 2024 01:45:36 +0000
Message-ID: <310978.patch.f6cc2fac75f7@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978/commits/f6cc2fac75f7f5ed4a297720a450e106f7473b7a
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ssh-agent.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 nixos/modules/security/ssh-agent.nix

diff --git a/nixos/modules/security/ssh-agent.nix b/nixos/modules/security/ssh-agent.nix
new file mode 100644
index 000000000000..2f06977325f3
--- /dev/null
+++ b/nixos/modules/security/ssh-agent.nix
@@ -0,0 +1,26 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.security.SSHAgent;
+in {
+
+  options = {
+    security.SSHAgent = {
+      socket = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = "The path to the SSH agent socket";
+      };
+    };
+  };
+
+
+  config = lib.mkIf cfg.SSHAgent.socket != null {
+    environment.extraInit =   ''
+      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK=${cfg.SSHAgent.socket}
+      fi
+    '';
+  };
+
+
+}
\ No newline at end of file

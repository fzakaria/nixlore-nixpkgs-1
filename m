From: "mood" <74420740+no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] added a new option to set SSH_AUTH_SOCK
Date: Sun, 12 May 2024 01:45:37 +0000
Message-ID: <310978.patch.d7b6c9b1986f@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978/commits/d7b6c9b1986f8f1e9323bf582029dfb011a1e1f1
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ssh-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/ssh-agent.nix b/nixos/modules/security/ssh-agent.nix
index 2f06977325f3..4d98fdd0e2cb 100644
--- a/nixos/modules/security/ssh-agent.nix
+++ b/nixos/modules/security/ssh-agent.nix
@@ -14,7 +14,7 @@ in {
   };
 
 
-  config = lib.mkIf cfg.SSHAgent.socket != null {
+  config = lib.mkIf cfg.socket != null {
     environment.extraInit =   ''
       if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
         export SSH_AUTH_SOCK=${cfg.SSHAgent.socket}

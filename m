From: "mood" <74420740+no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Added a new option to set SSH_AUTH_SOCK
Date: Sun, 12 May 2024 01:45:38 +0000
Message-ID: <310978.patch.4e267506a571@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978/commits/4e267506a571893abc7adc50f0c1cef10d9b8eb9
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ssh-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/ssh-agent.nix b/nixos/modules/security/ssh-agent.nix
index 4d98fdd0e2cb..271383e4ee62 100644
--- a/nixos/modules/security/ssh-agent.nix
+++ b/nixos/modules/security/ssh-agent.nix
@@ -17,7 +17,7 @@ in {
   config = lib.mkIf cfg.socket != null {
     environment.extraInit =   ''
       if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then
-        export SSH_AUTH_SOCK=${cfg.SSHAgent.socket}
+        export SSH_AUTH_SOCK=${cfg.socket}
       fi
     '';
   };

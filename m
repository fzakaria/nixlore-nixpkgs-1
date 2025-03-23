From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mastodon: chroot into mastodon home directory to prevent error
Date: Sun, 23 Mar 2025 17:01:45 +0000
Message-ID: <392447.patch.f5462231c31b@nixpkgs.nixlore.dev>
In-Reply-To: <392447@nixpkgs.nixlore.dev>
References: <392447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392447/commits/f5462231c31bdb2eacd703410a34ac28f3535d09
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `chdir': Permission denied @ dir_chdir0 - /home/user (Errno::EACCES)
---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 80352fc4c920..f3faf7550d07 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -150,7 +150,7 @@ let
 
       sudo=exec
       if [[ "$USER" != ${cfg.user} ]]; then
-        sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env'
+        sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env --chroot=/var/lib/mastodon/'
       fi
       $sudo ${cfg.package}/bin/tootctl "$@"
     '';

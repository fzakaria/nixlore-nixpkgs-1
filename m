From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/guix: set proxy env vars for guix-daemon
Date: Wed, 15 Jan 2025 07:19:47 +0000
Message-ID: <373948.patch.370ac8df3ec3@nixpkgs.nixlore.dev>
In-Reply-To: <373948@nixpkgs.nixlore.dev>
References: <373948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373948/commits/370ac8df3ec3bbd5321b27ad3e217ec7f203ab2b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/guix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 049a6a5b4222..501760ab0533 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -283,7 +283,7 @@ in
         # It's similar to Nix daemon so there's no question whether or not this
         # should be sandboxed.
         systemd.services.guix-daemon = {
-          environment = serviceEnv;
+          environment = serviceEnv // config.networking.proxy.envVars;
           script = ''
             exec ${lib.getExe' package "guix-daemon"} \
               --build-users-group=${cfg.group} \

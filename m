From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] linger-users: use systemd directory options
Date: Sun, 08 Dec 2024 13:21:05 +0000
Message-ID: <363209.patch.e3cb0fe2ca98@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209/commits/e3cb0fe2ca984caf2acbc45bf28a9d2e7d271be0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using systemd properties avoids the need for manually running mkdir and
cd commands, and helps systemd clean up properly when appropriate.

Suggested-By: Grimmauld <grimmauld@grimmauld.de>
---
 nixos/modules/config/users-groups.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 98966fc1a7cb..ae866c915a6f 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -899,7 +899,6 @@ in
 
         script =
           let
-            lingerDir = "/var/lib/systemd/linger";
             userPartition = lib.lists.partition (u: u.linger) (builtins.attrValues cfg.users);
             lingeringUserNames = map (u: u.name) userPartition.right;
             nonLingeringUserNames = map (u: u.name) userPartition.wrong;
@@ -915,8 +914,6 @@ in
                 id "$1" >/dev/null
             }
 
-            mkdir -vp ${lingerDir}
-            cd ${lingerDir}
             shopt -s dotglob nullglob
             for user in *; do
                 if ! user_configured "$user"; then
@@ -934,7 +931,11 @@ in
             fi
           '';
 
-        serviceConfig.Type = "oneshot";
+        serviceConfig = {
+          Type = "oneshot";
+          StateDirectory = "systemd/linger";
+          WorkingDirectory = "/var/lib/systemd/linger";
+        };
       };
 
       # Warn about user accounts with deprecated password hashing schemes

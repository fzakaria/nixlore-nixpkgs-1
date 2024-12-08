From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linger-users: log when deconfiguring linger
Date: Sun, 08 Dec 2024 13:21:06 +0000
Message-ID: <363209.patch.2130c0a63ef1@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209/commits/2130c0a63ef1c630019ae6ae10202aa6246ae8f7
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd has recorded that a user should be lingering despite them not
having an account on the system, that record is removed.  When that
happens, log for the sake of future debugging and investigations.

Suggested-By: Grimmauld <grimmauld@grimmauld.de>
---
 nixos/modules/config/users-groups.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index ae866c915a6f..d059bbc43391 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -919,6 +919,7 @@ in
                 if ! user_configured "$user"; then
                     # systemd has this user configured to linger despite them not
                     # existing.
+                    echo "Removing linger for missing user $user" >&2
                     rm -- "$user"
                 fi
             done

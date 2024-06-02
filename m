From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gollum: fix systemd tempfile permission
Date: Sun, 02 Jun 2024 16:05:33 +0000
Message-ID: <316697.patch.b5c7987b5232@nixpkgs.nixlore.dev>
In-Reply-To: <316697@nixpkgs.nixlore.dev>
References: <316697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316697/commits/b5c7987b5232927c8df3fe23ee065722e49a63ea
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When services.gollum.{user,group} was specified a value other than its
default (i.e. "gollum"), the build failed due to referencing a
non-existing user.
---
 nixos/modules/services/misc/gollum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index b73528abaf65..126e5db1d26a 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -117,7 +117,7 @@ in
     users.groups."${cfg.group}" = { };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' - ${config.users.users.gollum.name} ${config.users.groups.gollum.name} - -"
+      "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
     ];
 
     systemd.services.gollum = {

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/engelsystem: prune template cache on version changes
Date: Thu, 22 Aug 2024 17:15:06 +0000
Message-ID: <336584.patch.fe0d323af527@nixpkgs.nixlore.dev>
In-Reply-To: <336584@nixpkgs.nixlore.dev>
References: <336584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336584/commits/fe0d323af527b8d222312d251dc876b44bf05d29
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to 3.5.0 we noticed, that registering would redirect to
the login page and not work at all. At the same time the admin user was
unable to access its user settings.

This issue could be tracked back to the template cache, that must be
invalidated between release upgrades.
---
 nixos/modules/services/web-apps/engelsystem.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index fe815f0a9742..fcc0fc923bf8 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -163,7 +163,17 @@ in {
         Group = "engelsystem";
       };
       script = ''
-        ${cfg.package}/bin/migrate
+        versionFile="/var/lib/engelsystem/.version"
+        version=$(cat "$versionFile" 2>/dev/null || echo 0)
+
+        if [[ $version != ${cfg.package.version} ]]; then
+          # prune template cache between releases
+          rm -rfv /var/lib/engelsystem/storage/cache/*
+
+          ${cfg.package}/bin/migrate
+
+          echo ${cfg.package.version} > "$versionFile"
+        fi
       '';
       after = [ "engelsystem-init.service" "mysql.service" ];
     };

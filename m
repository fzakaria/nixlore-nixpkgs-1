From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/homebox: disable GitHub checks
Date: Wed, 29 Jan 2025 18:12:38 +0000
Message-ID: <377788.patch.74caec48d2e3@nixpkgs.nixlore.dev>
In-Reply-To: <377788@nixpkgs.nixlore.dev>
References: <377788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377788/commits/74caec48d2e3de8ea30255af8ce60602e99c8cf4
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't make sense to have it enabled by default on NixOS.
---
 nixos/modules/services/web-apps/homebox.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index 9b72a45e7d34..e3a4c0faa8e9 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -24,6 +24,7 @@ in
         HBOX_STORAGE_DATA = "/var/lib/homebox/data";
         HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
         HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
+        HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
         HBOX_MODE = "production";
       '';
       description = ''
@@ -43,6 +44,7 @@ in
       HBOX_STORAGE_DATA = mkDefault "/var/lib/homebox/data";
       HBOX_STORAGE_SQLITE_URL = mkDefault "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
       HBOX_OPTIONS_ALLOW_REGISTRATION = mkDefault "false";
+      HBOX_OPTIONS_CHECK_GITHUB_RELEASE = mkDefault "false";
       HBOX_MODE = mkDefault "production";
     };
     systemd.services.homebox = {

From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Fixing quoting
Date: Mon, 29 Apr 2024 18:45:23 +0000
Message-ID: <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/731fc79d17aba9e714476cf5dff31e32ef66afdb
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/quickwit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
index 250187790a0b..d24174fe4448 100644
--- a/nixos/modules/services/search/quickwit.nix
+++ b/nixos/modules/services/search/quickwit.nix
@@ -63,8 +63,8 @@ in
     };
     users.groups.quickwit = {};
     system.activationScripts.makeQuickwitDir = ''
-      mkdir -p ${cfg.settings.data_dir}
-      chown -R ${config.users.users.quickwit.name}:${config.users.users.quickwit.group} ${cfg.settings.data_dir}
+      mkdir -p "${cfg.settings.data_dir}"
+      chown -R "${config.users.users.quickwit.name}:${config.users.users.quickwit.group}" "${cfg.settings.data_dir}"
     '';
     systemd.services.quickwit = {
       description = "Quickwit search engine";

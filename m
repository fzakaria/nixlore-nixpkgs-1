From: "revol-xut" <revol-xut@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: fixed ExecStartPre of systemd-unit
Date: Fri, 05 Jan 2024 23:35:07 +0000
Message-ID: <279033.patch.c04e4fbf2dd8@nixpkgs.nixlore.dev>
In-Reply-To: <279033@nixpkgs.nixlore.dev>
References: <279033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279033/commits/c04e4fbf2dd81b3775ceaa884d7b9096df00c3be
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/listmonk.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
index be2f9680ca5a..f69737d0dd67 100644
--- a/nixos/modules/services/mail/listmonk.nix
+++ b/nixos/modules/services/mail/listmonk.nix
@@ -187,7 +187,8 @@ in {
           # Indeed, it will try to create all the folders and realize one of them already exist.
           # Therefore, we have to create it ourselves.
           ''${pkgs.coreutils}/bin/mkdir -p "''${STATE_DIRECTORY}/listmonk/uploads"''
-          "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --install --upgrade --yes"
+          "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --install --yes"
+          "${cfg.package}/bin/listmonk --config ${cfgFile} --idempotent --upgrade --yes"
           "${updateDatabaseConfigScript}/bin/update-database-config.sh"
         ];
         ExecStart = "${cfg.package}/bin/listmonk --config ${cfgFile}";

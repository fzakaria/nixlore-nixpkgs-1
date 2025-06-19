From: "Kristian" <kristian@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: refactor postgresql assertion
Date: Thu, 19 Jun 2025 09:36:31 +0000
Message-ID: <418113.patch.6f641ebc2deb@nixpkgs.nixlore.dev>
In-Reply-To: <418113@nixpkgs.nixlore.dev>
References: <418113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418113/commits/6f641ebc2deba9d1db07e341103f4fad1bcae875
X-GitHub-Login: kristiandrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index a604bc88b3bf..a71bbb8f28d7 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1238,7 +1238,7 @@ in
         message = "services.gitlab.secrets.activeRecordSaltFile must be set!";
       }
       {
-        assertion = versionAtLeast postgresqlPackage.version "16";
+        assertion = cfg.databaseCreateLocally -> (versionAtLeast postgresqlPackage.version "16");
         message = "PostgreSQL >= 16 is required to run GitLab 18. Follow the instructions in the manual section for upgrading PostgreSQL here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading";
       }
     ];

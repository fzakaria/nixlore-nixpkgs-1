From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/forgejo/docs: document migration via gitea impersonation
Date: Mon, 13 Nov 2023 17:07:32 +0000
Message-ID: <267248.patch.9d66f3e038ff@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248/commits/9d66f3e038ff569081bc2b24e09a27b8ae510529
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.md | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
index d671dcb186d6..61762073dc17 100644
--- a/nixos/modules/services/misc/forgejo.md
+++ b/nixos/modules/services/misc/forgejo.md
@@ -10,7 +10,11 @@ See [upstream docs](https://forgejo.org/docs/latest/)
 
 The method of choice for running forgejo used to be with the
 `services.gitea` module. For migrating such a setup to the
-`services.forgejo` module (for default options):
+`services.forgejo` module:
+
+### for default options
+
+for PostgreSQL, adapt accordingly on other DBs
 
 ```sh
 systemctl stop gitea
@@ -23,3 +27,21 @@ nixos-rebuild switch
 chown -R forgejo:forgejo /var/lib/forgejo
 systemctl restart forgejo
 ```
+
+### impersonating gitea
+
+Alternatively, instead of renaming the database, the state folder and
+changing the user, the forgejo module can be set up to directly work
+with gitea state. Be careful to disable `services.gitea`, when doing
+this.
+
+```nix
+services.forgejo = {
+  enable = true;
+  user = "gitea";
+  group = "gitea";
+  stateDir = "/var/lib/gitea";
+  database.name = "gitea";
+  database.user = "gitea";
+};
+```

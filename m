From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Tue, 14 Nov 2023 15:58:43 +0000
Message-ID: <267248.rc1392831787@nixpkgs.nixlore.dev>
In-Reply-To: <267248.patch.0e75aa8304a3@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev> <267248.patch.0e75aa8304a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#discussion_r1392831787
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md

WIP, but no idea how to improve it further.
I tested the "full-migration" a while ago and fixed some typos in [your original comment](https://github.com/NixOS/nixpkgs/pull/248310#issuecomment-1676480490), btw @bendlas.

````diff
diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
index 366fbd008aee..6a3407382085 100644
--- a/nixos/modules/services/misc/forgejo.md
+++ b/nixos/modules/services/misc/forgejo.md
@@ -4,23 +4,37 @@ Forgejo is a soft-fork of gitea, with strong community focus, as well
 as on self-hosting and federation. [Codeberg](https://codeberg.org) is
 deployed from it.
 
-See [upstream docs](https://forgejo.org/docs/latest/)
+See [upstream docs](https://forgejo.org/docs/latest/).
+
+The method of choice for running forgejo is using [`services.forgejo`](#opt-services.forgejo.enable).
+
+::: {.warning}
+Running forgejo using `services.gitea.package = pkgs.forgejo` is no longer
+recommended.
+If you experience issues with your instance using `services.gitea`,
+**DO NOT** report them to the `services.gitea` module maintainers.
+**DO** report them to the `services.forgejo` module maintainers instead.
+:::
 
 ## Migration from Gitea {#module-forgejo-migration-gitea}
 
-The method of choice for running forgejo used to be with the
-`services.gitea` module. For migrating such a setup to the
-`services.forgejo` module:
+::: {.note}
+Migrating is, while not strictly necessary at this point, highly recommended.
+Both modules and projects are likely to divide further with each release.
+Which might lead to an even more involved migration.
+:::
 
-**NOTE:** migration is not strictly necessary at this point, since the
-gitea - drop-in method is expected to continue working for the time
-being.
+### Full-Migration {#module-forgejo-migration-gitea-default}
 
-### for default options {#module-forgejo-migration-gitea-default}
+This will migrate the state directory (data), rename and chown the database and
+delete the gitea user.
 
-for PostgreSQL, adapt accordingly on other DBs
+::: {.note}
+This will also change the git remote ssh-url user from `gitea@` to `forgejo@`,
+when using the host's openssh server (default) instead of the integrated one.
+:::
 
-**NOTE:** this will also change git url user from `gitea@` to `forgejo@`
+Instructions for PostgreSQL (default). Adapt accordingly for other databases:
 
 ```sh
 systemctl stop gitea
@@ -30,18 +44,21 @@ runuser -u postgres -- psql -c '
   ALTER DATABASE gitea RENAME TO forgejo;
 '
 nixos-rebuild switch
+systemctl stop forgejo
 chown -R forgejo:forgejo /var/lib/forgejo
 systemctl restart forgejo
 ```
 
-### impersonating gitea {#module-forgejo-migration-gitea-impersonate}
+### Alternatively, keeping the gitea user {#module-forgejo-migration-gitea-impersonate}
 
-Alternatively, instead of renaming the database, the state folder and
-changing the user, the forgejo module can be set up to directly work
-with gitea state. Be careful to disable `services.gitea`, when doing
-this.
+Alternatively, instead of renaming the database, copying the state folder and
+changing the user, the forgejo module can be set up to re-use the old storage
+locations and database, instead of having to copy or rename them.
+Make sure to disable `services.gitea`, when doing this.
 
 ```nix
+services.gitea.enable = false;
+
 services.forgejo = {
   enable = true;
   user = "gitea";
@@ -50,4 +67,13 @@ services.forgejo = {
   database.name = "gitea";
   database.user = "gitea";
 };
+
+users.users,gitea = {
+  home = "/var/lib/gitea";
+  useDefaultShell = true;
+  group = "gitea";
+  isSystemUser = true;
+};
+
+users.groups.gitea = {};
 ```
````

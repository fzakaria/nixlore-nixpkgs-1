From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud27: 27.1.3 -> 27.1.4; nextcloud26: 26.0.8 -> 26.0.9
Date: Sat, 25 Nov 2023 22:57:11 +0000
Message-ID: <269527.rc1405254294@nixpkgs.nixlore.dev>
In-Reply-To: <269527.rc1405245322@nixpkgs.nixlore.dev>
References: <269527@nixpkgs.nixlore.dev> <269527.rc1405245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269527#discussion_r1405254294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -62,6 +65,7 @@ in {
>  
>        services.postgresql = {
>          enable = true;
> +        package = pkgs.postgresql_14;

otherwise the setup fails and I was to lazy to give the proper permissions:

```
nextcloud # [    8.120489] systemd[1]: Started PostgreSQL Server.
nextcloud # [    8.124548] systemd[1]: Starting nextcloud-setup.service...
nextcloud # [    9.224207] postgres[999]: [999] WARNING:  no privileges could be revoked for "nextcloud"
nextcloud # [    9.302305] postgres[992]: [992] ERROR:  permission denied for schema public at character 14
nextcloud # [    9.303310] postgres[992]: [992] STATEMENT:  CREATE TABLE oc_migrations (app VARCHAR(255) NOT NULL, version VARCHAR(255) NOT NULL, PRIMARY KEY(app, version))
nextcloud # [    9.312801] nextcloud-setup-start[982]: Error while trying to initialise the database: An exception occurred while executing a query: SQLSTATE[42501]: Insufficient privilege: 7 ERROR:  permission denied for schema public
nextcloud # [    9.314932] nextcloud-setup-start[982]: LINE 1: CREATE TABLE oc_migrations (app VARCHAR(255) NOT NULL, versi...
nextcloud # [    9.316465] nextcloud-setup-start[982]:                      ^
nextcloud # [    9.319421] nextcloud-setup-start[982]: Trace: #0 /nix/store/ay71npxcw8gafabr4vaxsn6pkbdm5xmc-nextcloud-27.1.4/3rdparty/doctrine/dbal/src/Connection.php(1814): Doctrine\DBAL\Driver\API\PostgreSQL\ExceptionConverter->convert(Object(Doctrine\DBAL\Driver\PDO\Exception), Object(Doctrine\DBAL\Query))
```

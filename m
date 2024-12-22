From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 22 Dec 2024 22:15:19 +0000
Message-ID: <367433.rc1895075404@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895051714@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895051714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1895075404
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -85,18 +85,56 @@ let
> [...]
> +      # NOTE: This wrapper is both used in the internal nextcloud service units
> +      #       and by users outside a service context for administration. As such,
> +      #       when there's an existing CREDENTIALS_DIRECTORY, we inherit it for use
> +      #       in the nix_read_secret() php function.
> +      #       When there's no CREDENTIALS_DIRECTORY we try to use systemd-run to
> +      #       load the credentials just as in a service unit.
> +      # NOTE: If there are no credentials that are required at runtime then there's no need
> +      #       to load any credentials.

This is the output of `nextcloud-occ status` with logging enabled for whenever a file path is being read

```diff
       function nix_read_secret($file) {
         $credential_file = getenv("CREDENTIALS_DIRECTORY") . "/" . $file;
+        error_log($credential_file);
         if (!is_readable($credential_file)) {
```

```
$ nextcloud-occ status
/run/credentials/run-u13.service/dbpass
  - installed: true
  - version: 30.0.4.1
  - versionstring: 30.0.4
  - edition: 
  - maintenance: false
  - needsDbUpgrade: false
  - productname: Nextcloud
  - extendedSupport: false
```

I've just pushed additional changes that make the script exit with error code 1, the previously thrown `RuntimeException` would be caught somewhere:

```
subtest: Ensure nextcloud-occ is working
nextcloud: must succeed: nextcloud-occ status
nextcloud # [   23.857755] systemd[1]: Starting /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/c6i258wgrwgg8aladc0v97k39cs2sgp6-php-with-extensions-8.3.15/bin/php occ status...
nextcloud # [   23.897224] systemd[1]: Started /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/c6i258wgrwgg8aladc0v97k39cs2sgp6-php-with-extensions-8.3.15/bin/php occ status.
nextcloud # [   23.984784] nextcloud-update-db-start[1148]: oc_filecache table updated successfully.
nextcloud # [   23.985753] nextcloud-update-db-start[1148]: Adding additional systag_by_objectid index to the oc_systemtag_object_mapping table, this can take some time...
nextcloud # [   24.110756] systemd[1]: run-u4.service: Main process exited, code=exited, status=1/FAILURE
nextcloud # [   24.112105] systemd[1]: run-u4.service: Failed with result 'exit-code'.
nextcloud: output: Cannot read credential 'dbpass' passed by NixOS, $CREDENTIALS_DIRECTORY is not set!

Test "Ensure nextcloud-occ is working" failed with error: "command `nextcloud-occ status` failed (exit code 1)"
```

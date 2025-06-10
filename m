From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove unused version logic
Date: Tue, 10 Jun 2025 06:53:00 +0000
Message-ID: <413043.rc2137057572@nixpkgs.nixlore.dev>
In-Reply-To: <413043.rc2133672557@nixpkgs.nixlore.dev>
References: <413043@nixpkgs.nixlore.dev> <413043.rc2133672557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413043#discussion_r2137057572
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1233,9 +1225,6 @@ in
>              serviceConfig.LoadCredential = [
>                "adminpass:${cfg.config.adminpassFile}"
>              ] ++ runtimeSystemdCredentials;
> -            # On Nextcloud ≥ 26, it is not necessary to patch the database files to prevent
> -            # an automatic creation of the database user.
> -            environment.NC_setup_create_db_user = lib.mkIf (nextcloudGreaterOrEqualThan "26") "false";

Ah yes, I read the check the wrong way around. It defaults to true, but we always want to have it false: https://github.com/nextcloud/server/blob/9cc2b01d5f43605837a9af72f55b989066d8cfe7/lib/private/Setup/AbstractDatabase.php#L73.
Even before it would have been fine to always set the env var as older versions would simply not make sense of it.

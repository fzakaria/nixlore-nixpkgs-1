From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 12:12:43 +0000
Message-ID: <367433.rc1923609356@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899162420@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899162420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1923609356
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1020,19 +1052,29 @@ in {
> [...]
>            # On Nextcloud ≥ 26, it is not necessary to patch the database files to prevent
>            # an automatic creation of the database user.
>            environment.NC_setup_create_db_user = lib.mkIf (nextcloudGreaterOrEqualThan "26") "false";
>          };
>          nextcloud-cron = {
>            after = [ "nextcloud-setup.service" ];
> +          # FIXME: In contrast to the occ wrapper script running phpCli directly will not
> +          #        set NEXTCLOUD_CONFIG_DIR correctly currently.

Changed in https://github.com/NixOS/nixpkgs/compare/db42190f5e64dd4c8ce24b138d1195b3e307b1e3..e08ac4cf2a450205b8c7484139cb2d6989d16936

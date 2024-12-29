From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 16:46:29 +0000
Message-ID: <367433.rc1899162420@nixpkgs.nixlore.dev>
In-Reply-To: <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899162420
X-GitHub-Login: Ma27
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

Can you explain why you added a fixme for that?

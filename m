From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 10:49:52 +0000
Message-ID: <367433.rc1923498404@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899162420@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899162420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1923498404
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

I think the comment is good for clarification, but I don't really see this as something super-actionable, so I think I'd prefer `NOTE:` here.

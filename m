From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 12:05:43 +0000
Message-ID: <367433.rc1923600984@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899175989@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899175989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1923600984
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1009,57 +1039,94 @@ in {
> [...]
> +          # FIXME: In contrast to the occ wrapper script running phpCli directly will not
> +          #        set NEXTCLOUD_CONFIG_DIR correctly currently.
>            environment.NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
> +          script = ''
> +            # NOTE: This early returns the script when nextcloud is in maintenance mode
> +            #       or needs `occ upgrade`. Using ExecCondition= is not possible here
> +            #       because it doesn't work with systemd credentials.
> +            ${lib.getExe occ} status -e; [ $? -ne 0 ] && exit 0

Just verified by hand that this behaves as expected.

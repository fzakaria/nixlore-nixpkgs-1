From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 01 Jan 2025 01:15:22 +0000
Message-ID: <367433.rc1900303521@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899175989@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899175989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1900303521
X-GitHub-Login: networkException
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

I've changed the implementation to use `status --output=json`, feels nicer compared to `-e` anyways: https://github.com/NixOS/nixpkgs/compare/4d4d3672a52c630e4a3f7970b5c3aa1bb2beda00..3d64615e8a60490360283fad2ed7b8bca6f29372

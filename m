From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Mon, 07 Jul 2025 23:53:07 +0000
Message-ID: <413422.rc2191212317@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2190685635@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2190685635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2191212317
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1213,9 +1227,45 @@ in
>  
>                ${lib.getExe occ} config:system:delete trusted_domains
>  
> +              # Get list of currently enabled apps
> +              ENABLED_APPS=$(${lib.getExe occ} app:list | ${lib.getExe pkgs.gnused} -n '/^Enabled:/,/^Disabled:/p' | ${lib.getExe pkgs.gnugrep} '^ *- ' | ${lib.getExe pkgs.gnused} 's/^ *- \([^:]*\):.*$/\1/' | tr '\n' ' ' | ${lib.getExe pkgs.gnused} 's/ $//')

other script parts also use lib.getExe to have the final path ... also as it runs inside systemd context the PATH var is quite limited. and I dont want to let it break silent in the future so explizite declaring it should be a good idea ...

From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Mon, 07 Jul 2025 23:57:48 +0000
Message-ID: <413422.rc2191216337@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2190685635@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2190685635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2191216337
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

```
Environment="PATH=/nix/store/r8cszz3d6hsbiswc4aj2ch72r92m9xm9-nextcloud-occ/bin:/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin:/nix/store/7y59hzi3svdj1xjddjn2k7km96pi
fcyl-findutils-4.10.0/bin:/nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin:/nix/store/clbb2cvigynr235ab5zgi18dyavznlk2-gnused-4.9/bin:/nix/store/if9z6wmzmb07j63c02mvfkhn
1mw1w5p4-systemd-257.5/bin:/nix/store/r8cszz3d6hsbiswc4aj2ch72r92m9xm9-nextcloud-occ/sbin:/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/sbin:/nix/store/7y59hzi3svdj1xjdd
jn2k7km96pifcyl-findutils-4.10.0/sbin:/nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/sbin:/nix/store/clbb2cvigynr235ab5zgi18dyavznlk2-gnused-4.9/sbin:/nix/store/if9z6wmzmb
07j63c02mvfkhn1mw1w5p4-systemd-257.5/sbin"
```

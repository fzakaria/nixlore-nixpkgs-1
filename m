From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Tue, 08 Jul 2025 14:04:45 +0000
Message-ID: <413422.rc2192629090@nixpkgs.nixlore.dev>
In-Reply-To: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2192629090
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1245,9 +1255,49 @@ in
>  
>                ${lib.getExe occ} config:system:delete trusted_domains
>  
> +              # Get list of currently enabled apps
> +              ENABLED_APPS=$(${lib.getExe occ} app:list | sed -n '/^Enabled:/,/^Disabled:/p' | grep '^ *- ' | sed 's/^ *- \([^:]*\):.*$/\1/' | tr '\n' ' ' | sed 's/ $//')

```suggestion
              ENABLED_APPS=$(${lib.getExe occ} app:list --output json | ${lib.getExe pkgs.jq} -r '.enabled | keys | join(" ")')
```

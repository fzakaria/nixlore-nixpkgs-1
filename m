From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Also install when config.php exists but is empty
Date: Fri, 21 Mar 2025 13:42:11 +0000
Message-ID: <391375.rc2007607226@nixpkgs.nixlore.dev>
In-Reply-To: <391375.patch.34da0bd4fc7a@nixpkgs.nixlore.dev>
References: <391375@nixpkgs.nixlore.dev> <391375.patch.34da0bd4fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391375#discussion_r2007607226
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1058,7 +1058,7 @@ in {
>              '') [ "nix-apps" "apps" ]}
>  
>              # Do not install if already installed
> -            if [[ ! -e ${datadir}/config/config.php ]]; then
> +            if [[ ! -e ${datadir}/config/config.php ]] || [[ ! -s ${datadir}/config/config.php ]]; then

```suggestion
            if [[ ! -s ${datadir}/config/config.php ]]; then
```

I think `-s` implies `-e`.

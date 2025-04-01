From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: check if ownership of datadir and config is correct
Date: Tue, 01 Apr 2025 17:56:13 +0000
Message-ID: <379581.rc2023406692@nixpkgs.nixlore.dev>
In-Reply-To: <379581.patch.39dcdc5c9b1a@nixpkgs.nixlore.dev>
References: <379581@nixpkgs.nixlore.dev> <379581.patch.39dcdc5c9b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379581#discussion_r2023406692
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1002,6 +1020,19 @@ in {
>                exit 1
>              fi
>  
> +            ${optionalString (!cfg.disablePathSafetyCheck) ''
> +              # Check if systemd-tmpfiles setup worked correctly
> +              for i in config data; do
> +                if [[ ! -O "${datadir}/$i" ]]; then
> +                  echo "${datadir}/$i is not owned by user 'nextcloud'!"

As for the data/ directory it seems only PHP's `is_writable` is used to check if the directory is "OK": https://github.com/nextcloud/server/blob/fdc0b1ecf423e400257edf868a51d5873fc66c64/lib/private/Setup.php#L248

Here it could totally be owned by another user, however there is another check that ensures the permissions are 0770 at max: https://github.com/nextcloud/server/blob/fdc0b1ecf423e400257edf868a51d5873fc66c64/lib/private/legacy/OC_Util.php#L596

So some more fine-grained checks would be better here.

From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Wed, 11 Dec 2024 04:02:47 +0000
Message-ID: <361627.rc1879299789@nixpkgs.nixlore.dev>
In-Reply-To: <361627.rc1878487087@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev> <361627.rc1878487087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#discussion_r1879299789
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -353,6 +354,21 @@ in
> [...]
>  
> +    systemd.tmpfiles.settings = {
> +      immich = {
> +        # Redundant to the `UMask` service config setting on new installs, but installs made in
> +        # early 24.11 created world-readable media storage by default, which is a privacy risk. This
> +        # fixes those installs.
> +        "${cfg.mediaLocation}" = {
> +          d = {

Good catch, thanks!

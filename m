From: "transgwender" <transgwender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 08:36:19 +0000
Message-ID: <413463.rc2123137157@nixpkgs.nixlore.dev>
In-Reply-To: <413463.rc2123121585@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.rc2123121585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2123137157
X-GitHub-Login: transgwender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -113,6 +113,11 @@ let
>  
>      cp --remove-destination /etc/resolv.conf "$root/etc/resolv.conf"
>  
> +    if [ -n "$FLAKE" ]; then
> +      # we create the etc/nixos-container config file, then if we utilize the update function, we can then build all the necessary system files for the container
> +      ${nixos-container}/bin/nixos-container update "$INSTANCE"

From what I can tell, there is a bug in nixos-container update that it will only actually work on future updates if the garbage is cleared from store. So first run is fine, future does nothing. But regardless of that, yeah, should probably change it to only operate if first startup/files are not there, just for sake of being clean and consistent. Will do

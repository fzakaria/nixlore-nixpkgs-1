From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Sun, 06 Jul 2025 00:09:11 +0000
Message-ID: <413463.rc2187854217@nixpkgs.nixlore.dev>
In-Reply-To: <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2187854217
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -113,6 +113,11 @@ let
>  
>      cp --remove-destination /etc/resolv.conf "$root/etc/resolv.conf"
>  
> +    if [ -n "$FLAKE" ] && [ ! -e "/nix/var/nix/profiles/per-container/$INSTANCE/system" ]; then
> +      # we create the etc/nixos-container config file, then if we utilize the update function, we can then build all the necessary system files for the container
> +      ${nixos-container}/bin/nixos-container update "$INSTANCE"

```suggestion
      ${lib.getExe nixos-container} update "$INSTANCE"
```

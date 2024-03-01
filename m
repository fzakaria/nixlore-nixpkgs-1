From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Fri, 01 Mar 2024 07:20:43 +0000
Message-ID: <292115.rc1508579501@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1508559750@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1508559750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1508579501
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -4,6 +4,42 @@ let
> [...]
> +    to your extra config, you would unset `wireplumber.script-engine`.
> +    If you don't want to accidentally unset sub-attributes in the same top-level
> +    attribute like this, then be sure to copy the defaults for the top-level
> +    attribute (in this case `context.properties`).
> +  '';
> +  mkConfigFileFromDefault = name: extraConfig:
> +    {
> +      "share/wireplumber/${name}.conf" = pkgs.writeText name (

The way I tested this was to copy over `/usr/share/wireplumber/wireplumber.conf` into `/etc/wireplumber` and then setting `log.level = 4` in `context.properties` at the top and setting `context.properties = {}` at the bottom. Maybe the way to go is just to not copy `/usr/share/wireplumber/wireplumber.conf` and hope WP merges `/etc` and `/share` contents. Does wireplumber pick up the files from `/run/current-system/sw/share/wireplumber`?

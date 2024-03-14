From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 14 Mar 2024 14:58:45 +0000
Message-ID: <287236.rc1525032650@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1525032650
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,78 @@
> [...]
> +  hardened = false;
> +};
>  ```
>  
> -The `enable` option is mainly kept for backward compatibility, as defining netbird
> -tunnels through the `tunnels` option is more expressive.
> +This will set up a `netbird.service` listening on the port `51820` associated to the
> +`wt0` interface. There will also be `netbird-wt0` binary installed in addition to `netbird`.

Using the config from https://docs.netbird.io/how-to/installation#linux
```nix
 { config, pkgs, ... }:
 {
   services.netbird.enable = true; # for netbird service & CLI
   environment.systemPackages = [ pkgs.netbird-ui ]; # for GUI
 }
```

And then running as described in https://docs.netbird.io/how-to/installation#running-net-bird-with-sso-login doesn't work as expected:
```
% netbird up
netbird: command not found
```

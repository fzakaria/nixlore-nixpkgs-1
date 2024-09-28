From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: remove unneeded hacks
Date: Sat, 28 Sep 2024 20:02:21 +0000
Message-ID: <341992.rc1779746710@nixpkgs.nixlore.dev>
In-Reply-To: <341992.patch.15119b82443c@nixpkgs.nixlore.dev>
References: <341992@nixpkgs.nixlore.dev> <341992.patch.15119b82443c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341992#discussion_r1779746710
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -59,12 +52,8 @@ with lib;
> [...]
> -      path = [
> -        pkgs.iproute2
> -        # Needed for ping
> -        "/run/wrappers"
>          # See https://github.com/NixOS/nixpkgs/issues/262681
> -      ] ++ (lib.optional config.networking.resolvconf.enable
> +      path = (lib.optional config.networking.resolvconf.enable
>          config.networking.resolvconf.package);

Formatting nit (deindent the comment and remove the now unnecessary parentheses).

```nix
# See https://github.com/NixOS/nixpkgs/issues/262681
path = lib.optional config.networking.resolvconf.enable
  config.networking.resolvconf.package;
```

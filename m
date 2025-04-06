From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Sun, 06 Apr 2025 12:47:44 +0000
Message-ID: <351678.rc2030142738@nixpkgs.nixlore.dev>
In-Reply-To: <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r2030142738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/agnos.nix b/nixos/modules/security/agnos.nix
> @@ -0,0 +1,306 @@
> [...]
> +      configFile = format.generate "agnos.toml" cfg.settings;
> +      port = lib.toInt (lib.last (builtins.split ":" cfg.settings.dns_listen_addr));
> +
> +      useNftables = config.networking.nftables.enable;
> +
> +      # nftables implementation for temporarilyOpenFirewall
> +      nftablesSetup = pkgs.writeShellScript "agnos-fw-setup" ''
> +        ${pkgs.nftables}/bin/nft add element inet nixos-fw temp-ports "{ tcp . ${toString port} }"

```suggestion
        ${lib.getExe pkgs.nftables} add element inet nixos-fw temp-ports "{ tcp . ${toString port} }"
```
And similar below. `${lib.getExe' iptables "iptables"}` in helpers.

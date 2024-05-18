From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Sat, 18 May 2024 20:30:26 +0000
Message-ID: <312472.rc1605892982@nixpkgs.nixlore.dev>
In-Reply-To: <312472.patch.c4fd7cf16d53@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.patch.c4fd7cf16d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1605892982
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -130,8 +130,8 @@ in
>              relevant = config.systemd.network.enable;
>              root = config.systemd.network.netdevs;
>              peer = (x: x.wireguardPeers);
> -            key = (x: if x.wireguardPeerConfig ? PublicKey then x.wireguardPeerConfig.PublicKey else null);
> -            description = "${options.systemd.network.netdevs}.\"<name>\".wireguardPeers.*.wireguardPeerConfig.PublicKey";
> +            key = (x: if x ? PublicKey then x.PublicKey else null);

```suggestion
            key = (x: x.PublicKey or null);
```

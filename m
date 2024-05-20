From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Mon, 20 May 2024 15:34:13 +0000
Message-ID: <312472.rc1606936223@nixpkgs.nixlore.dev>
In-Reply-To: <312472.rc1605892982@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.rc1605892982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1606936223
X-GitHub-Login: Ma27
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

Done.

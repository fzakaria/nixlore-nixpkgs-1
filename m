From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3
Date: Sat, 21 Sep 2024 02:54:25 +0000
Message-ID: <343208.rc1769458746@nixpkgs.nixlore.dev>
In-Reply-To: <343208.patch.3e2bf57c9cd1@nixpkgs.nixlore.dev>
References: <343208@nixpkgs.nixlore.dev> <343208.patch.3e2bf57c9cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343208#discussion_r1769458746
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10636,9 +10636,9 @@ self: super: with self; {
>  
>    proton-vpn-network-manager = callPackage ../development/python-modules/proton-vpn-network-manager { };
>  
> -  proton-vpn-network-manager-openvpn = callPackage ../development/python-modules/proton-vpn-network-manager-openvpn { };
> +  proton-vpn-network-manager-openvpn = self.proton-vpn-network-manager; # Alias added 20-09-2024
>  
> -  proton-vpn-network-manager-wireguard = callPackage ../development/python-modules/proton-vpn-network-manager-wireguard { };
> +  proton-vpn-network-manager-wireguard = self.proton-vpn-network-manager; # Alias added 20-09-2024

Please use `python-aliases.nix` instead.

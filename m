From: "StrongSand94191" <StrongSand94191@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Private Internet Access VPN
Date: Thu, 10 Oct 2024 18:26:21 +0000
Message-ID: <347539.c2405775582@nixpkgs.nixlore.dev>
In-Reply-To: <347539@nixpkgs.nixlore.dev>
References: <347539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347539#issuecomment-2405775582
X-GitHub-Login: StrongSand94191
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this request is about the GUI, but FYI I wrote a PIA + NetworkManager NixOS module some time ago, and I configure my system like this:
> 
> ```nix
> { config, lib, pkgs, ... }:
> 
> {
>   networking.networkmanager.pia-vpn.enable = true;
>   networking.networkmanager.pia-vpn.usernameFile = config.sops.secrets."pia_vpn_username".path;
>   networking.networkmanager.pia-vpn.passwordFile = config.sops.secrets."pia_vpn_password".path;
>   networking.networkmanager.pia-vpn.serverList =
>     [ "denmark" "fi" "nl-amsterdam" "no" "sweden" "uk-london" "us-newyorkcity" ];
> 
>   sops.secrets."pia_vpn_username" = {};
>   sops.secrets."pia_vpn_password" = {};
> }
> ```
> 
> This allows enabling/disabling VPN with NetworkManager. Is there interest in having this in NixOS?

yes that would be cool

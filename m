From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 14:35:20 +0000
Message-ID: <287236.rc1487970987@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1487911963@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1487911963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487970987
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,336 @@
> [...]
> +                  As of 2024-02-13 it is not possible to start a Netbird client daemon without immediately
> +                  connecting to the network, but it is [planned for a near future](https://github.com/netbirdio/netbird/projects/2#card-91718018).
> +                '';
> +              };
> +
> +              openFirewall = mkOption {
> +                type = bool;
> +                default = true;

I'd argue it doesn't make much sense setting it up to connect to LAN peers over the internet by default while the port is securely authenticated anyway.

There is some precedence for secure connection services:
- https://github.com/NixOS/nixpkgs/blob/f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8/nixos/modules/services/networking/wgautomesh.nix#L51
- https://github.com/NixOS/nixpkgs/blob/f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8/nixos/modules/services/networking/ssh/sshd.nix#L220
- https://github.com/NixOS/nixpkgs/blob/f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8/nixos/modules/programs/mosh.nix#L13

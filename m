From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Wed, 02 Apr 2025 19:56:42 +0000
Message-ID: <394130.rc2025496711@nixpkgs.nixlore.dev>
In-Reply-To: <394130.rc2025477868@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev> <394130.rc2025477868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2025496711
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/amnezia-vpn.nix b/nixos/modules/programs/amnezia-vpn.nix
> @@ -10,16 +10,24 @@ in
> [...]
> -      services."AmneziaVPN".wantedBy = [ "multi-user.target" ];
> +      packages = [ cfg.package ];
> +      services."AmneziaVPN" = {
> +        wantedBy = [ "multi-user.target" ];
> +        path = with pkgs; [
> +          procps
> +          iproute2
> +          sudo

sudo is hardcoded in the whole linux router file, for example [here](https://github.com/amnezia-vpn/amnezia-client/blob/f1b045f8a89f050e915368cedc01aea73b5a0fb6/service/server/router_linux.cpp#L195)

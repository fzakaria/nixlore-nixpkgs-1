From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Wed, 02 Apr 2025 20:00:57 +0000
Message-ID: <394130.rc2025501864@nixpkgs.nixlore.dev>
In-Reply-To: <394130.rc2025477868@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev> <394130.rc2025477868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2025501864
X-GitHub-Login: K900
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

I assume making it use netlink is out of scope here?

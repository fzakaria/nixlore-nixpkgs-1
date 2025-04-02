From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Wed, 02 Apr 2025 19:41:09 +0000
Message-ID: <394130.rc2025477868@nixpkgs.nixlore.dev>
In-Reply-To: <394130.patch.b4fc0f82bc03@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev> <394130.patch.b4fc0f82bc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2025477868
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

This won't work because sudo in the store is not suid. Why does it need sudo, anyway?

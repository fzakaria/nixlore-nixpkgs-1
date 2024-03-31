From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Sun, 31 Mar 2024 02:02:45 +0000
Message-ID: <275126.rc1545524428@nixpkgs.nixlore.dev>
In-Reply-To: <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1545524428
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh
> @@ -0,0 +1,49 @@
> [...]
> +
> +    nft add element inet nixos-fw "$protocol-ports" "{ $port }"
> +  ;;
> +  "show")
> +    nft list table inet nixos-fw
> +  ;;
> +  "reset")
> +    systemctl reload nftables.service

Reloading nftables for undoing port changes is a bit excessive, see: https://github.com/NixOS/nixpkgs/issues/286584.

Instead of the current approach, I would suggest add a set of type `inet_proto . inet_service`, call it something like `tool-ports`, and let this command do a single flush of this set.

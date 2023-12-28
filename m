From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: fix redefinition of skb_vlan_eth_hdr
Date: Thu, 28 Dec 2023 17:56:45 +0000
Message-ID: <277369.rc1437810331@nixpkgs.nixlore.dev>
In-Reply-To: <277369.rc1437782833@nixpkgs.nixlore.dev>
References: <277369@nixpkgs.nixlore.dev> <277369.rc1437782833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277369#discussion_r1437810331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/batman-adv/default.nix b/pkgs/os-specific/linux/batman-adv/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>      sha256 = cfg.sha256.${pname};
>    };
>  
> +  patches = [
> +    ./fix-skb_vlan_eth_hdr-conflict-in-stable.patch

TOFU, build it and you'll see it.

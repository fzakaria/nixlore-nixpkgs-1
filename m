From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: fix redefinition of skb_vlan_eth_hdr
Date: Thu, 28 Dec 2023 16:56:07 +0000
Message-ID: <277369.rc1437782833@nixpkgs.nixlore.dev>
In-Reply-To: <277369.patch.703e8c433ebe@nixpkgs.nixlore.dev>
References: <277369@nixpkgs.nixlore.dev> <277369.patch.703e8c433ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277369#discussion_r1437782833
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

use `fetchpatch2` instead with https://git.open-mesh.org/batman-adv.git/commitdiff_plain/be69e50e8c249ced085d41ddd308016c1c692174?hp=74d3c5e1c682a9efe31b75e8986668081a4b5341.

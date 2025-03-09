From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 19:26:21 +0000
Message-ID: <385356.rc1986400782@nixpkgs.nixlore.dev>
In-Reply-To: <385356.rc1986348892@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.rc1986348892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1986400782
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -13,26 +13,38 @@
> [...]
> -        --replace "'/sbin/ip'" "'${iproute2}/bin/ip'" \
> -        --replace "'/sbin/iptables'" "'${iptables}/bin/iptables'"
> +        --replace-fail "'/sbin/ip'" "'${iproute2}/bin/ip'" \
> +        --replace-fail "'/sbin/iptables'" "'${iptables}/bin/iptables'"
>      '';
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  # One would expect setuptools should be part of the build-system

[x] done

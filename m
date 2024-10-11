From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Fri, 11 Oct 2024 15:39:43 +0000
Message-ID: <324615.rc1797132274@nixpkgs.nixlore.dev>
In-Reply-To: <324615.rc1797066204@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev> <324615.rc1797066204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#discussion_r1797132274
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
> @@ -36,13 +45,34 @@ case $1 in
> [...]
>    "reset")
> -    systemctl restart firewall.service
> +    case $BACKEND in
> +        iptables)
> +            systemctl restart firewall.service
> +            ;;
> +        nftables)
> +            nft flush set inet nixos-fw "temp-ports"

It's intentional, since otherwise it's very disruptive. It's especially so when you uses nft sets, everything added there will also be lost.

Arguably the same should be done for iptables by setting up a separate chain, but I don't have bandwidth for it now, I just want to get nftables functionality to work on par with iptables so more people can switch over.

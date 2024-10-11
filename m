From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Fri, 11 Oct 2024 14:46:56 +0000
Message-ID: <324615.rc1797066204@nixpkgs.nixlore.dev>
In-Reply-To: <324615.patch.cabbab19e218@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev> <324615.patch.cabbab19e218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#discussion_r1797066204
X-GitHub-Login: MarcelCoding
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

Note: This implementation differs from the one with iptables. With iptables, all rules are being reset to the definitions done with nix. With nftables only temporarily opened ports are flushed. 

I appreciate the nftables implementation more, as it respects dynamic rules done by other tools like Docker, but maybe this should be highlighted, or the subcommands for nftables should be renamed, and a notice added that reset only works with iptables and for nftables the unit should be restarted manually.
Alternatively, reset could be implemented for nftables with the same functionality, and the current implementation gets moved into another separate subcommand.

Although I am also fine with the implementation as it is right now.

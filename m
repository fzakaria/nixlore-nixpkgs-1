From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nat: Match iptables behavior with nftables, add externalIP check
Date: Fri, 11 Oct 2024 00:12:17 +0000
Message-ID: <277016.rc1796244411@nixpkgs.nixlore.dev>
In-Reply-To: <277016.rc1794297686@nixpkgs.nixlore.dev>
References: <277016@nixpkgs.nixlore.dev> <277016.rc1794297686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277016#discussion_r1796244411
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nat.nix b/nixos/tests/nat.nix
> @@ -1,100 +1,275 @@
> [...]
> +                exit 1
> +            fi
> +
> +            ADDRESS="$1"
> +            HOSTNAME="$2"
> +
> +            function test_icmp() { timeout 3 ping -c 1 $ADDRESS; }
> +            function test_http() { [[ `timeout 3 curl $ADDRESS` == "$HOSTNAME" ]] || echo "hello world" 1>&2; }

Quite embarrassingly, this debug print actually hides a test failure. I've fixed this and will get this pushed ASAP. Thanks for finding this. (The tests were the issue, not the NAT)

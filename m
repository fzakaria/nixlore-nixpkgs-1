From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 06:14:47 +0000
Message-ID: <275126.rc1429544947@nixpkgs.nixlore.dev>
In-Reply-To: <275126.rc1429534803@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.rc1429534803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1429544947
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
> @@ -3,14 +3,30 @@
> [...]
> +              allowedTCPPorts = [ 10003 ];
> +              allowedTCPPortRanges = [ { from = 10000; to = 10005; } ];
> +            };
> +            interfaces.eth3 = {
> +              allowedUDPPorts = [ 10003 ];
> +              allowedUDPPortRanges = [ { from = 10000; to = 10005; } ];
> +            };
> +          };

This part is to test if the syntax of the generated ruleset is correct. The firewall functionality is not tested here.

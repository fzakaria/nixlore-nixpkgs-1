From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 12:06:41 +0000
Message-ID: <273510.rc1422373740@nixpkgs.nixlore.dev>
In-Reply-To: <273510.patch.cdc24ab40989@nixpkgs.nixlore.dev>
References: <273510@nixpkgs.nixlore.dev> <273510.patch.cdc24ab40989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510#discussion_r1422373740
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1396,6 +1396,8 @@ in
>        "net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
>        "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
>        "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
> +      # allow all users to do ICMP echo requests (ping)
> +      "net.ipv4.ping_group_range" = "0 2147483647";

Any reason you are not `mkDefault`ing it?

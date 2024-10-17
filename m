From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Thu, 17 Oct 2024 16:29:51 +0000
Message-ID: <349320.rc1805084823@nixpkgs.nixlore.dev>
In-Reply-To: <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev> <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#discussion_r1805084823
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -250,7 +250,7 @@ in
>              Restart = "always";
>              AmbientCapabilities = [ "CAP_NET_ADMIN" "CAP_NET_RAW" "CAP_NET_BIND_SERVICE" ];
>              ReadWritePaths = [ "/proc/sys/net/ipv6" ]
> -              ++ lib.optionals useResolvConf [ "/etc/resolv.conf" "/run/resolvconf" ];
> +              ++ lib.optionals useResolvConf ([ "/run/resolvconf" ] ++ config.networking.resolvconf.subscriberFiles);

Perhaps we should expose the full list of required read/write paths (including /run/resolvconf)?  Either by renaming `subscriberFiles` or by adding a new option?

This may end up needing to be used in other places (e.g. VPN client).

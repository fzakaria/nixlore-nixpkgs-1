From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Thu, 17 Oct 2024 17:19:30 +0000
Message-ID: <349320.rc1805142965@nixpkgs.nixlore.dev>
In-Reply-To: <349320.rc1805084823@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev> <349320.rc1805084823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#discussion_r1805142965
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

Ah, okay.  Just in case it's useful, this is what I see:

```
-rw-r----- 1 dhcpcd dhcpcd     115 Oct 17 13:24  /run/resolvconf/interfaces/enp4s0.dhcp
-rw-rw-r-- 1 root   resolvconf  23 Oct 15 23:23  /run/resolvconf/interfaces/static
-rw-rw-r-- 1 root   resolvconf 151 Oct 17 08:32  /run/resolvconf/interfaces/tun0
-rw-rw-r-- 1 root   resolvconf   2 Oct 15 23:23 '/run/resolvconf/metrics/0000001 static'
-rw-r----- 1 dhcpcd dhcpcd       2 Oct 17 13:24 '/run/resolvconf/metrics/0001002 enp4s0.dhcp'
```

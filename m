From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Thu, 17 Oct 2024 16:56:01 +0000
Message-ID: <349320.rc1805116123@nixpkgs.nixlore.dev>
In-Reply-To: <349320.rc1805084823@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev> <349320.rc1805084823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#discussion_r1805116123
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

> Before worrying about other unprivileged clients invoking resolvconf, I should deal with the fact it doesn't set the right group on the generated files.

Are you talking about something other than what this PR is fixing?  The files all have `resolvconf` as the group for me.

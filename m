From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Sat, 09 Nov 2024 17:16:31 +0000
Message-ID: <348517.rc1835474021@nixpkgs.nixlore.dev>
In-Reply-To: <348517.rc1835468218@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev> <348517.rc1835468218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#discussion_r1835474021
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1471,8 +1464,11 @@ in
> [...]
>          in ''
> -          # enable and prefer IPv6 privacy addresses by default
> -          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.bash}/bin/sh -c 'echo ${sysctl-value} > /proc/sys/net/ipv6/conf/$name/use_tempaddr'"
> +          # Enable and prefer IPv6 privacy addresses by default
> +          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.procps}/bin/sysctl -w net.ipv6.conf.all.use_tempaddr=${sysctl-value}"
> +          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.procps}/bin/sysctl -w net.ipv6.conf.default.use_tempaddr=${sysctl-value}"
> +          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.procps}/bin/sysctl -w net.ipv6.conf.$name.use_tempaddr=${sysctl-value}"
> +          ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.procps}/bin/sysctl -w net.ipv6.conf.lo.use_tempaddr=-1"

The `net.ipv6.conf.$name.use_tempaddr=${sysctl-value}` rule overwrites the `-1` in interface 'lo' value to `2`. The last rule returns the default value.

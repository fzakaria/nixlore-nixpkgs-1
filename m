From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Sat, 09 Nov 2024 16:59:33 +0000
Message-ID: <348517.rc1835468218@nixpkgs.nixlore.dev>
In-Reply-To: <348517.patch.865df2b04a0b@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev> <348517.patch.865df2b04a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#discussion_r1835468218
X-GitHub-Login: ElvishJerricco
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

I hadn't noticed last time I looked, but this is adding several extra values that weren't there before. Why?

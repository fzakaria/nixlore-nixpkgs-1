From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 09:40:08 +0000
Message-ID: <283768.rc1467422083@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467364694@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467422083
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix

Yeah I also thought about it, but wanted to push out something that works before refining it indefinitely:
- `mosquitto` could clash on:
	- `listener 9001` which could be adjusted by changing `mq.internal.port` or `internalListenAddress` (it is highly unlikely anything would listen on the default `127.0.0.2:9001`,
	- topic names: would require prefixing on netmaker code side (mayble I'll do it)
- `coredns` seems to only be configured to read `netmaker.hosts` file:
	- I don't really know how to compose it properly in nixos config so it doesn't clash with other CoreDNS config
- `caddy` should be fine as the configuration is `virtualHosts` scoped except:
	```
      networking.firewall.allowedTCPPorts = [ 80 443 ];
      systemd.services.caddy.serviceConfig.AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
	```

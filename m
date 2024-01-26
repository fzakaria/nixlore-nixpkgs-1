From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 11:14:55 +0000
Message-ID: <283768.rc1467534824@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467364694@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467534824
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix

- I'm pretty sure `mosquitto.listeners` list gets merged by the nix module so it should not be an issue.
- `coredns` is covered by [reusable snippet](https://coredns.io/manual/configuration/#reusable-snippets) mixed with `coredns.defaults.config`
- covered by `cfg.webserver.openFirewall` defaulting to `true`
- I'm pretty sure that `CAP_NET_BIND_SERVICE` is required for caddy to listen on low ports (80/443) because it runs at it's own user

generally Netmaker wants to be exposed to the internet on a specific domain with TLS, the more I dig into it the more I see it could accommodate to non-public TLS running on private network itself (could probably implement nixos test in containers), but let's not get ahead of ourselves and implement everything at once.

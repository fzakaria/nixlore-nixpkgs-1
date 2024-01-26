From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 10:04:36 +0000
Message-ID: <283768.rc1467447597@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467364694@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467447597
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix

- I think there's potential issue with `mosquitto` in case of `services.mosquitto.listeners`, where we should merge the potential objects in user configuration and the one we are defining here to allow additional listeners to be defined by user. 
- `coredns` is probably be harder to correctly merge user defined config and one required for `netmaker`
- In caddy I've missed the `networking.firewall.allowedTCPPorts = [ 80 443 ];` setting, this shouldn't be enabled by default and should be configurable. I don't know what does the `AmbientCapabilities` and how to handle them.

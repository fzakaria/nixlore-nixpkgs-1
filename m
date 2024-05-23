From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Thu, 23 May 2024 15:47:59 +0000
Message-ID: <312472.rc1611938137@nixpkgs.nixlore.dev>
In-Reply-To: <312472.rc1605894882@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.rc1605894882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1611938137
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -95,65 +95,63 @@ let
> [...]
> -            optionalAttrs (route.options ? advmss) {
> -              TCPAdvertisedMaximumSegmentSize = route.options.advmss;
> -            } //
> -            optionalAttrs (route.options ? ttl-propagate) {
> -              TTLPropagate = route.options.ttl-propagate == "enabled";
> -            };
> -        });
> +          optionalAttrs (route.address != null && route.prefixLength != null) {

I meant as in https://github.com/lheckemann/nixpkgs/commit/cf50bd0aa1a0d9271fd0c547f435b5c9a2a0f2c0 -- without mkMerge.

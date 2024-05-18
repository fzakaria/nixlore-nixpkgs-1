From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Sat, 18 May 2024 20:46:57 +0000
Message-ID: <312472.rc1605894882@nixpkgs.nixlore.dev>
In-Reply-To: <312472.patch.f9f943b36eb1@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.patch.f9f943b36eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1605894882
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

Could we be using `mkIf` rather than chaining `optionalAttrs` here?

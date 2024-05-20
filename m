From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Mon, 20 May 2024 15:34:52 +0000
Message-ID: <312472.rc1606936889@nixpkgs.nixlore.dev>
In-Reply-To: <312472.rc1605894882@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.rc1605894882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1606936889
X-GitHub-Login: Ma27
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

Yes indeed.
Used an mkMerge/mkIf chain. Tests don't seem to have changed, so it was indeed a no-op here, but still the correct thing to do I think.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Tue, 11 Jun 2024 07:21:40 +0000
Message-ID: <318604.rc1634330722@nixpkgs.nixlore.dev>
In-Reply-To: <318604.patch.d4d5fd718d3e@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.patch.d4d5fd718d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1634330722
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
> @@ -102,6 +103,37 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +        ipv6PREF64Prefixes = [ { Prefix = "64:ff9b::/96"; } ];
> +        ipv6SendRAConfig = {
> +          EmitDNS = true;
> +          DNS = "_link_local";
> +        };
> +      };
> +
> +      services.resolved.extraConfig = ''

So resolved does not have any support for this yet? Is there an upstream issue we can link to?

I assume once that's supported, we would not need to do any custom DNS setup here?

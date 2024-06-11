From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Tue, 11 Jun 2024 09:25:41 +0000
Message-ID: <318604.rc1634514972@nixpkgs.nixlore.dev>
In-Reply-To: <318604.rc1634330722@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.rc1634330722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1634514972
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

Yes, exactly. Would you feel like opening one?

- This feels like a logical successor after the pref64 stuff, so it would make sense to signal interest in it
- It would allow others looking at the code and module options to understand why we went with the coredns route 
- it makes it easy to know when we can drop coredns from here again

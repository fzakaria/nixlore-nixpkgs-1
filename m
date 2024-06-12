From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Wed, 12 Jun 2024 04:58:37 +0000
Message-ID: <318604.rc1635816724@nixpkgs.nixlore.dev>
In-Reply-To: <318604.rc1634330722@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.rc1634330722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1635816724
X-GitHub-Login: jmbaur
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

I'm actually not super sure that adding a DNS64 component to systemd-resolved would be a good idea. If a client running systemd-networkd is already able to obtain the PREF64 prefix from the router advertisements, what good is it for systemd-resolved to serve up modified DNS responses to applications when the machine should be smart enough to setup a clat interface so the unmodified DNS A RRs can be used directly. I do get that we are kinda in a weird place right now where systemd-networkd exposes this information about the PLAT prefix existing, but doesn't (yet) take any responsibility in setting up a clat interface, and at the same time no software that I'm aware yet reads this exposed information, so software such as clatd is left to do "discovery" of the presence of a NAT64 machine by virtue of it receiving DNS64 responses. I think the logical move forward is for systemd-networkd to add proper 464xlat support and/or for more software to start reading from the info exposed by networkd.

In regards to using coredns for this test, I'm happy to use another DNS server if you think that would be best, I am just personally familiar with the coredns config and with the config being quite terse for this use case.

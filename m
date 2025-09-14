From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:12:55 +0000
Message-ID: <398587.rc2347235439@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347235439
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/lib.nix b/nixos/modules/services/networking/firewalld/lib.nix
> @@ -0,0 +1,55 @@
> [...]
> +  mkPortOption =
> +    {
> +      optional ? false,
> +    }:
> +    mkOption {
> +      type =
> +        let
> +          type = either port (submodule {

Aside: I was looking at the existing `networking.firewall.allow*PortRanges` options, where it felt like a similar `either` union would make sense there instead. I guess we could just `mkRenamedOptionModule ["allowedUDPPortRanges"] ["allowedUDPPorts"]` at some point, once `allowedUDPPorts` has an `either` type.

Definitely not in scope for this PR, it just triggered my memory seeing you take this approach!

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 09:48:04 +0000
Message-ID: <398587.rc2347225848@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347225848
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +{
> +  imports = [
> +    ./service.nix
> +    ./settings.nix
> +    ./zone.nix
> +  ];
> +
> +  options.services.firewalld = {

Sorry to ask such a trivial question, but why `services.firewalld` instead of `networking.firewalld`? Wouldn't the latter be consistent with the existing `networking.nftables` options?

Or alternatively, do you think `networking.nftables` should be renamed to `services.nftables` at some point?

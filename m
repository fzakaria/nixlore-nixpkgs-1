From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Fri, 01 Mar 2024 16:58:39 +0000
Message-ID: <282401.rc1509266781@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.315229bcd718@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.315229bcd718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1509266781
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -123,7 +123,18 @@
> [...]
> +              # … because we want to to be able to reinstantiate `nixpkgs.pkgs`
> +              # with the (possibly different) `nixpkgs.system` specified in
> +              # `./nixos/lib/testing/nodes.nix`.  This means that only package
> +              # overrides specified in the `overlays` or
> +              # `config.packageOverrides` arguments to Nixpkgs will be passed
> +              # through to `nixpkgs.pkgs`.
> +              config.nixpkgs.overlays = lib.mkDefault pkgs.overlays;
> +              config.nixpkgs.config = lib.mkDefault pkgs.config;

This was too much of a breaking change, regressing evaluation performance and possibly other things, considering that this part is heavily, thoroughly used.

Fortunately, we can don't have to pick the same solution in both places. I'm sending a few commits that bring this closer to the previous solution and fix some other small problems.

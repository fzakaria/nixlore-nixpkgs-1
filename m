From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:28:07 +0000
Message-ID: <406740.rc2101199970@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101199970
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/release_file.nix b/pkgs/development/cuda-modules/db/release_file.nix
> @@ -0,0 +1,53 @@
> [...]
> +assert lib.isAttrs attrs;
> +assert lib.all (child: child ? releases) (lib.attrValues attrs);
> +
> +{ config, ... }:
> +
> +rec {
> +  package = {
> +    pname = lib.mapAttrs (pname: _: 1) attrs;

I'm assuming these should be `unit`?

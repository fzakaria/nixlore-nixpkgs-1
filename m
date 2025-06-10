From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:18:29 +0000
Message-ID: <406740.rc2138783879@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138783879
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,90 @@
> [...]
> +in
> +
> +assert lib.isAttrs attrs;
> +assert lib.all (child: child ? releases) (lib.attrValues attrs);
> +
> +{ config, ... }:
> +
> +rec {

It was my understanding that using the `rec` keyword instead of using `config` to create recursive relationships breaks overriding, since `rec` will just present a snapshot of the value, rather than using the value produced by the fixed-point, like going through `config` will.
Will that be a problem for this module? If the configuration is meant to be supplied in full, probably not; but if users are able to modify one or two values and then expect dependent values to change, they might be surprised that they do not.

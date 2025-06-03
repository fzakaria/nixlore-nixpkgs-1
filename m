From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:12:16 +0000
Message-ID: <406740.rc2124938468@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124938468
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/db.nix b/pkgs/development/cuda-modules/_cuda/lib/db.nix
> @@ -0,0 +1,200 @@
> [...]
> +      # NOTE: We haven't moved `cudaCapabilities` &co to the platform yet, so we expect the user to `//`-merge the attribute to `hostPlatform`
> +      isJetson = hostPlatform.isJetson or false;
> +      systemStringMatches =
> +        (isJetson -> db.system.isJetson.${systemNv} or false)
> +        && lib.hasAttr db.system.fromNvidia.${systemNv} hostPlatform.system;
> +      constraintsSatisfied = builtins.all lib.id (
> +        pname: constraints: lib.mapAttrsToList (sign: version: false)
> +      ) archive.extraConstraints;

This doesn't seem correct -- `builtins.all` is oversaturated, `lib.mapAttrsToList` is undersaturated, etc.

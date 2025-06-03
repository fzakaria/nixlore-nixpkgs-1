From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:53:07 +0000
Message-ID: <406740.rc2124991032@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124991032
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/db.nix b/pkgs/development/cuda-modules/_cuda/lib/db.nix
> @@ -0,0 +1,200 @@
> [...]
> +        # Versioned attributes (e.g. `cudnn_8_9`) kept for compatibility
> +        lib.flip lib.concatMapAttrs (lib.removeAttrs db.release.package [ "cuda" ]) (
> +          productName: productVersions:
> +          lib.concatMapAttrs (
> +            _productVersion: packageVersions:
> +            lib.mapAttrs' (
> +              pname: version:
> +              lib.nameValuePair (mkVersionedPackageName productName version) {

Why does `mkVersionedPackageName` use `version` and not `productVersion`?

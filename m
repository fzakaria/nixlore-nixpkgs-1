From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 00:06:39 +0000
Message-ID: <329928.rc1999879274@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1999879274
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdp/package.nix b/pkgs/by-name/rd/rdp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "urschrei";
> +    repo = "rdp";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DqkifIzctC/f6as/X/+njb2aCFmf4yB1Nj/LMh2IQSY=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;

See if you can refactor this into `useFetchCargoVendor` before we start adding more Cargo.locks to the tree.

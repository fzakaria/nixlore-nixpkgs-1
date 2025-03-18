From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 16:50:15 +0000
Message-ID: <329928.rc2001509841@nixpkgs.nixlore.dev>
In-Reply-To: <329928.rc1999879274@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.rc1999879274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r2001509841
X-GitHub-Login: SuperSandro2000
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

That just makes it hard to update in the future. We can try to suggest that to upstream but if they don't do it, then we rather have it commited then every new updated someone doing an ew PR.

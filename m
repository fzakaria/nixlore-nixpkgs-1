From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Thu, 04 Apr 2024 19:42:39 +0000
Message-ID: <299648.rc1552329080@nixpkgs.nixlore.dev>
In-Reply-To: <299648.rc1544960924@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.rc1544960924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1552329080
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +      pkg-config
> +    ];
> +
> +    cargoHash = "sha256-NAVqwYJA0+X0dFC3PBaW+QJxvJtSgl4Y/VNfNO3jnLA=";
> +
> +    preBuild = ''
> +      cargo generate-lockfile
> +    '';

cargo passes --locked to enforce reproducibility.  instead of subverting that, if the upstream has a missing or broken lockfile, the correct solution is to vendor a fixed version of the lockfile within nixpkgs, then set `cargoLock.lockFile` to the vendored version.

if cargo continues to complain, use `ln -sf ${cargoLock.lockFile} Cargo.lock` in `postPatch` to make sure the upstream lockfile is replaced with the vendored one.
